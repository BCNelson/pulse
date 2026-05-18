import 'dart:async';
import 'dart:convert';

import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/chat_cache.dart';
import '../../core/ferry_client.dart';
import '../../graphql/operations/__generated__/chat.data.gql.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';

/// Stale-while-revalidate provider for the viewer's chat rooms. Emits
/// the drift-cached list immediately, then refetches `MyChatRooms` in
/// the background and writes the result back to drift, which re-emits
/// through the watch stream.
final cachedRoomListProvider =
    StreamProvider.autoDispose<List<GChatRoomSummaryData>>((ref) {
  final store = ref.watch(chatCacheStoreProvider);
  final client = ref.watch(ferryClientProvider);
  unawaited(_refetch(client, store));
  return store.watchMyRooms();
});

Future<void> _refetch(Client client, ChatCacheStore store) async {
  final req = GMyChatRoomsReq(
    (b) => b
      ..vars.first = 50
      ..fetchPolicy = FetchPolicy.NoCache,
  );
  try {
    final resp = await client.request(req).first;
    if (resp.hasErrors) return;
    final edges = resp.data?.myChatRooms.edges;
    if (edges == null) return;
    final rooms = <GChatRoomSummaryData>[];
    for (final e in edges) {
      // jsonEncode/Decode trip — see cached_tag_feed_provider for the
      // rationale on Flutter web's same-shape-different-serializer race.
      final summary = GChatRoomSummaryData.fromJson(
        jsonDecode(jsonEncode(e.node.toJson())) as Map<String, dynamic>,
      );
      if (summary != null) rooms.add(summary);
    }
    await store.replaceMyRooms(rooms);
  } catch (_) {
    // Offline / transient — keep whatever's in cache.
  }
}
