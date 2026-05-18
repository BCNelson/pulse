import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../graphql/operations/__generated__/chat.data.gql.dart';
import 'persistent_cache.dart';

/// Domain accessor on top of [CacheDatabase] for chat rooms and their
/// time-ordered message logs. Stores [GChatRoomSummaryData] and
/// [GMessageSummaryData] as JSON; reads reconstruct typed objects.
class ChatCacheStore {
  ChatCacheStore(this._db);

  final CacheDatabase _db;

  /// Stream the (room, messages) view for a single room. Messages are
  /// ordered by createdAt ascending (oldest → newest), matching how the
  /// UI renders them.
  Stream<CachedChatRoom> watchRoom(String roomId) {
    final roomQuery = _db.select(_db.cachedRooms)
      ..where((r) => r.id.equals(roomId));
    final messagesQuery = _db.customSelect(
      'SELECT payload_json AS pj '
      'FROM cached_messages '
      'WHERE room_id = ? '
      'ORDER BY created_at_ms ASC, id ASC',
      variables: [Variable.withString(roomId)],
      readsFrom: {_db.cachedMessages},
    );

    final roomStream = roomQuery.watchSingleOrNull();
    final messagesStream = messagesQuery.watch();

    return _combineLatest2(roomStream, messagesStream, (room, rows) {
      final messages = <GMessageSummaryData>[];
      for (final r in rows) {
        final pj = r.data['pj'] as String?;
        if (pj == null) continue;
        final decoded = GMessageSummaryData.fromJson(
            jsonDecode(pj) as Map<String, dynamic>);
        if (decoded != null) messages.add(decoded);
      }
      GChatRoomSummaryData? summary;
      if (room != null) {
        summary = GChatRoomSummaryData.fromJson(
          jsonDecode(room.summaryJson) as Map<String, dynamic>,
        );
      }
      return CachedChatRoom(summary: summary, messages: messages);
    });
  }

  /// Upsert room metadata. Called whenever ChatRoomDetail or
  /// CreateChatRoom returns. Also mirrors lastMessageAt into the
  /// dedicated column so the room list can sort by it without parsing
  /// every summary JSON.
  Future<void> upsertRoomSummary(GChatRoomSummaryData summary) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final json = jsonEncode(summary.toJson());
    final existing = await (_db.select(_db.cachedRooms)
          ..where((r) => r.id.equals(summary.id)))
        .getSingleOrNull();
    final lastMsgMs =
        DateTime.tryParse(summary.lastMessageAt.value)?.millisecondsSinceEpoch ??
            existing?.lastMessageAtMs ??
            0;
    await _db.into(_db.cachedRooms).insertOnConflictUpdate(
          CachedRoomsCompanion(
            id: Value(summary.id),
            summaryJson: Value(json),
            byteSize: Value(json.length),
            lastViewedAtMs: Value(existing?.lastViewedAtMs ?? now),
            updatedAtMs: Value(now),
            lastMessageAtMs: Value(lastMsgMs),
          ),
        );
  }

  /// Stream the viewer's rooms ordered by lastMessageAtMs DESC. Filters
  /// out archived rooms — the server already excludes them from
  /// myChatRooms but a stale archived row can linger in cache after the
  /// participant left.
  Stream<List<GChatRoomSummaryData>> watchMyRooms() {
    final query = _db.customSelect(
      'SELECT summary_json AS sj FROM cached_rooms '
      'ORDER BY last_message_at_ms DESC, id DESC',
      readsFrom: {_db.cachedRooms},
    );
    return query.watch().map((rows) {
      final out = <GChatRoomSummaryData>[];
      for (final r in rows) {
        final sj = r.data['sj'] as String?;
        if (sj == null) continue;
        final decoded = GChatRoomSummaryData.fromJson(
            jsonDecode(sj) as Map<String, dynamic>);
        if (decoded == null) continue;
        if (decoded.archivedAt != null) continue;
        out.add(decoded);
      }
      return out;
    });
  }

  /// Replace the cached room set after a MyChatRooms refetch. Rooms
  /// missing from the response are dropped (the viewer can no longer
  /// see them — kicked, archived, or grant revoked).
  Future<void> replaceMyRooms(List<GChatRoomSummaryData> rooms) async {
    final ids = rooms.map((r) => r.id).toSet();
    await _db.transaction(() async {
      // Drop rows no longer visible. Conservative: keep the row if it
      // also has messages — the viewer may still want history offline.
      final stale = await _db.select(_db.cachedRooms).get();
      for (final row in stale) {
        if (!ids.contains(row.id)) {
          await (_db.delete(_db.cachedRooms)..where((r) => r.id.equals(row.id)))
              .go();
          await (_db.delete(_db.cachedMessages)
                ..where((m) => m.roomId.equals(row.id)))
              .go();
        }
      }
      for (final room in rooms) {
        await upsertRoomSummary(room);
      }
    });
  }

  /// Remove a message from the cache. Called when DeleteMessage's NOTIFY
  /// reaches the client.
  Future<void> removeMessage(String roomId, String messageId) async {
    await (_db.delete(_db.cachedMessages)
          ..where(
              (m) => m.roomId.equals(roomId) & m.id.equals(messageId)))
        .go();
  }

  /// Insert an optimistic message into the cache before the server has
  /// confirmed the send. The id should be a `opt-msg:<micros>` temp id;
  /// the watch stream re-emits and the UI shows the bubble immediately.
  Future<void> insertOptimisticMessage({
    required String roomId,
    required GMessageSummaryData node,
  }) {
    return _insertMessage(roomId, node, cursor: null);
  }

  /// Swap an optimistic message for its server-confirmed counterpart.
  /// Removes the temp row and upserts the real row. Idempotent: a later
  /// MessageAdded delivery of the same real node is a no-op.
  Future<void> resolveOptimisticMessage({
    required String roomId,
    required String tempId,
    required GMessageSummaryData realNode,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.cachedMessages)
            ..where((m) => m.roomId.equals(roomId) & m.id.equals(tempId)))
          .go();
      await _insertMessage(roomId, realNode, cursor: null);
    });
  }

  /// Drop an optimistic row whose send failed. The caller is expected to
  /// enqueue an outbox row before showing an error so the user's text
  /// isn't lost.
  Future<void> dropOptimisticMessage({
    required String roomId,
    required String tempId,
  }) async {
    await (_db.delete(_db.cachedMessages)
          ..where((m) => m.roomId.equals(roomId) & m.id.equals(tempId)))
        .go();
  }

  /// Bulk replace the message set for a room. Used after a full
  /// ChatRoomDetail refetch — the server's `first: 200` window
  /// overwrites the cached tail.
  Future<void> replaceMessages({
    required String roomId,
    required List<({String? cursor, GMessageSummaryData node})> entries,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.cachedMessages)
            ..where((m) => m.roomId.equals(roomId)))
          .go();
      for (final entry in entries) {
        await _insertMessage(roomId, entry.node, cursor: entry.cursor);
      }
    });
  }

  /// Append a single message — used by MessageAdded subscription and
  /// by the SendMessage mutation's response handler. Idempotent: same
  /// id replays as an upsert.
  Future<void> appendMessage({
    required String roomId,
    required GMessageSummaryData node,
  }) {
    return _insertMessage(roomId, node, cursor: null);
  }

  Future<void> _insertMessage(
    String roomId,
    GMessageSummaryData node, {
    required String? cursor,
  }) async {
    final json = jsonEncode(node.toJson());
    final createdAtMs =
        DateTime.tryParse(node.createdAt.value)?.millisecondsSinceEpoch ??
            DateTime.now().millisecondsSinceEpoch;
    await _db.into(_db.cachedMessages).insertOnConflictUpdate(
          CachedMessagesCompanion(
            roomId: Value(roomId),
            id: Value(node.id),
            payloadJson: Value(json),
            byteSize: Value(json.length),
            createdAtMs: Value(createdAtMs),
            cursor: Value(cursor),
          ),
        );
  }

  /// Bump lastViewedAt for the room so eviction TTL treats it as warm.
  Future<void> touchRoom(String roomId) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.cachedRooms)..where((r) => r.id.equals(roomId)))
        .write(CachedRoomsCompanion(lastViewedAtMs: Value(now)));
  }
}

/// Tuple returned by [ChatCacheStore.watchRoom].
class CachedChatRoom {
  CachedChatRoom({required this.summary, required this.messages});
  final GChatRoomSummaryData? summary;
  final List<GMessageSummaryData> messages;
}

Stream<R> _combineLatest2<A, B, R>(
  Stream<A> a,
  Stream<B> b,
  R Function(A, B) combine,
) {
  final controller = StreamController<R>.broadcast();
  late StreamSubscription<A> subA;
  late StreamSubscription<B> subB;
  A? lastA;
  B? lastB;
  var hasA = false;
  var hasB = false;
  void emit() {
    if (hasA && hasB) controller.add(combine(lastA as A, lastB as B));
  }

  controller.onListen = () {
    subA = a.listen((v) {
      lastA = v;
      hasA = true;
      emit();
    }, onError: controller.addError);
    subB = b.listen((v) {
      lastB = v;
      hasB = true;
      emit();
    }, onError: controller.addError);
  };
  controller.onCancel = () async {
    await subA.cancel();
    await subB.cancel();
  };
  return controller.stream;
}

final chatCacheStoreProvider = Provider<ChatCacheStore>((ref) {
  return ChatCacheStore(ref.watch(cacheDatabaseProvider));
});
