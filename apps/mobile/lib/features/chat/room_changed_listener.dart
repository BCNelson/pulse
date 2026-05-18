import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/chat_cache.dart';
import '../../core/ferry_client.dart';
import '../../graphql/operations/__generated__/chat.data.gql.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';

/// Subscribes to `roomChanged` and writes each event's updated
/// ChatRoomSummary into the persistent cache. The drift-backed room-list
/// stream re-emits and the UI rebuilds — no full refetch needed for the
/// common case (a peer sends a message in a room the viewer already has
/// cached).
final roomChangedListenerProvider =
    StreamProvider.autoDispose<GRoomChangedData>((ref) {
  final client = ref.watch(ferryClientProvider);
  final store = ref.watch(chatCacheStoreProvider);
  final req = GRoomChangedReq();
  final controller = StreamController<GRoomChangedData>.broadcast();
  final sub = client.request(req).listen((resp) {
    final data = resp.data;
    if (data == null || resp.hasErrors) return;
    controller.add(data);
    final summary = GChatRoomSummaryData.fromJson(
      jsonDecode(jsonEncode(data.roomChanged.room.toJson()))
          as Map<String, dynamic>,
    );
    if (summary != null) {
      // Fire-and-forget — drift watch is the source of truth for UI.
      store.upsertRoomSummary(summary);
    }
  });
  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
});
