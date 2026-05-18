import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/chat_cache.dart';
import '../../core/ferry_client.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/chat.data.gql.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';
import '../../graphql/operations/__generated__/viewer.req.gql.dart';
import 'chat_reply_target.dart';

/// Shows the per-message actions bottom sheet: Reply, Edit (author-only),
/// Delete (author-only), Promote (room must have a tag). Caller passes
/// the room summary so we can hide Promote on tag-less rooms.
Future<void> showMessageActionsSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String roomId,
  required GMessageSummaryData message,
  required GChatRoomSummaryData? room,
}) {
  final viewerId =
      ref.read(ferryClientProvider).cache.readQuery(GViewerReq())?.viewer?.id;
  final isAuthor = viewerId != null && viewerId == message.author.id;
  final canPromote = room != null && room.tags.isNotEmpty;
  return showModalBottomSheet(
    context: context,
    builder: (_) => SafeArea(
      child: _ActionsBody(
        roomId: roomId,
        message: message,
        isAuthor: isAuthor,
        canPromote: canPromote,
      ),
    ),
  );
}

class _ActionsBody extends ConsumerStatefulWidget {
  const _ActionsBody({
    required this.roomId,
    required this.message,
    required this.isAuthor,
    required this.canPromote,
  });

  final String roomId;
  final GMessageSummaryData message;
  final bool isAuthor;
  final bool canPromote;

  @override
  ConsumerState<_ActionsBody> createState() => _ActionsBodyState();
}

class _ActionsBodyState extends ConsumerState<_ActionsBody> {
  bool _busy = false;

  void _reply() {
    ref.read(chatReplyTargetProvider.notifier).set(ChatReplyTarget(
          messageId: widget.message.id,
          authorName: widget.message.author.displayName,
          body: widget.message.body,
        ));
    Navigator.of(context).pop();
  }

  Future<void> _edit() async {
    Navigator.of(context).pop();
    final newBody = await showDialog<String>(
      context: context,
      builder: (_) => _EditDialog(initialBody: widget.message.body),
    );
    if (newBody == null) return;
    if (newBody.trim() == widget.message.body.trim()) return;
    final client = ref.read(ferryClientProvider);
    final req = GEditMessageReq(
      (b) => b
        ..vars.messageId = widget.message.id
        ..vars.body = newBody,
    );
    final resp = await client.request(req).first;
    if (resp.hasErrors) return;
    // The server's NOTIFY (chat.room.<id>, kind:"edited") fires the
    // messageAdded listener which upserts the new body into cache.
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete message?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!mounted) return;
    setState(() => _busy = true);
    final client = ref.read(ferryClientProvider);
    final req = GDeleteMessageReq((b) => b..vars.messageId = widget.message.id);
    final resp = await client.request(req).first;
    if (!mounted) return;
    setState(() => _busy = false);
    if (!resp.hasErrors) {
      // Drop locally too so the UI reflects deletion before the NOTIFY
      // round-trip lands.
      await ref
          .read(chatCacheStoreProvider)
          .removeMessage(widget.roomId, widget.message.id);
      if (!mounted) return;
      Navigator.of(context).pop();
    }
  }

  Future<void> _promote() async {
    setState(() => _busy = true);
    final client = ref.read(ferryClientProvider);
    final req =
        GPromoteMessageReq((b) => b..vars.messageId = widget.message.id);
    final resp = await client.request(req).first;
    if (!mounted) return;
    setState(() => _busy = false);
    if (resp.hasErrors || resp.data == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not promote message')),
      );
      return;
    }
    final postId = resp.data!.promoteMessage.id;
    Navigator.of(context).pop();
    context.go('/feed/p/$postId');
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final items = <Widget>[
      ListTile(
        leading: const Icon(Icons.reply_outlined),
        title: Text('reply', style: pulseMono(context, size: 12, color: t.ink)),
        onTap: _busy ? null : _reply,
      ),
      if (widget.isAuthor)
        ListTile(
          leading: const Icon(Icons.edit_outlined),
          title: Text('edit', style: pulseMono(context, size: 12, color: t.ink)),
          onTap: _busy ? null : _edit,
        ),
      if (widget.isAuthor)
        ListTile(
          leading: const Icon(Icons.delete_outline),
          title: Text('delete',
              style: pulseMono(context, size: 12, color: t.ink)),
          onTap: _busy ? null : _delete,
        ),
      if (widget.canPromote)
        ListTile(
          leading: const Icon(Icons.north_east),
          title: Text('promote to post',
              style: pulseMono(context, size: 12, color: t.ink)),
          onTap: _busy ? null : _promote,
        ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 4, width: 36,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: t.hair2,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        ...items,
        const SizedBox(height: 8),
      ],
    );
  }
}

class _EditDialog extends StatefulWidget {
  const _EditDialog({required this.initialBody});
  final String initialBody;

  @override
  State<_EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<_EditDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialBody);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit message'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 1,
        maxLines: 5,
        decoration: const InputDecoration(border: OutlineInputBorder()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
