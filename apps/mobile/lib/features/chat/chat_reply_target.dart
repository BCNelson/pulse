import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router.dart';

/// Per-room reply target. When non-null, the chat composer prepends a
/// reply pill and passes the messageId into `SendMessage.replyTo`. The
/// state resets to null whenever the open room changes — moving away
/// from a room drops its pending reply. Mirrors the comment reply
/// target pattern in core/selection.dart.
class ChatReplyTarget {
  const ChatReplyTarget({
    required this.messageId,
    required this.authorName,
    required this.body,
  });

  final String messageId;
  final String authorName;
  final String body;
}

class _ChatReplyTargetNotifier extends Notifier<ChatReplyTarget?> {
  @override
  ChatReplyTarget? build() {
    // Re-evaluate when the open room changes — leaving the room implicitly
    // clears the pending reply.
    ref.watch(currentRoomIdProvider);
    return null;
  }

  void set(ChatReplyTarget? target) => state = target;
}

final chatReplyTargetProvider =
    NotifierProvider<_ChatReplyTargetNotifier, ChatReplyTarget?>(
  _ChatReplyTargetNotifier.new,
);
