import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/chat_cache.dart';
import '../../core/ferry_client.dart';
import '../../core/outbox.dart';
import '../../core/router.dart';
import '../../design/atoms/pulse_chat_msg.dart';
import '../../design/atoms/pulse_day_divider.dart';
import '../../design/atoms/pulse_page_head.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/chat.data.gql.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';
import '../../graphql/operations/__generated__/viewer.req.gql.dart';
import '../composer/markdown_composer.dart';
import 'cached_chat_room_provider.dart';
import 'cached_room_list_provider.dart';
import 'chat_reply_target.dart';
import 'compose_dm_sheet.dart';
import 'message_actions_sheet.dart';
import 'message_added_listener.dart';
import 'room_changed_listener.dart';

class ChatPane extends ConsumerWidget {
  const ChatPane({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final roomId = ref.watch(currentRoomIdProvider);
    return Container(
      color: t.paper,
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth >= 720) {
            return Row(
              children: [
                const SizedBox(width: 280, child: _RoomList()),
                VerticalDivider(width: 1, color: t.hair, thickness: 1),
                Expanded(
                  child: roomId == null
                      ? const _RoomPlaceholder()
                      : _RoomDetail(roomId: roomId),
                ),
              ],
            );
          }
          return roomId == null
              ? const _RoomList()
              : _RoomDetail(roomId: roomId);
        },
      ),
    );
  }
}

class _RoomList extends ConsumerWidget {
  const _RoomList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    // Mount the live subscription. Fire-and-forget — cache writes drive
    // the list rebuild via the watch stream below.
    ref.listen(roomChangedListenerProvider, (_, __) {});

    final activeRoomId = ref.watch(currentRoomIdProvider);
    final roomsAsync = ref.watch(cachedRoomListProvider);
    final viewerId = ref.watch(_viewerIdProvider).asData?.value;

    return Container(
      color: t.paper2,
      child: Stack(
        children: [
          Column(
            children: [
              const PulsePageHead(title: 'Chat', subtitle: 'rooms · DMs'),
              Expanded(
                child: roomsAsync.when(
                  data: (rooms) => rooms.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'no rooms yet\nstart a DM →',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: pulseMonoFamily,
                                fontSize: 11,
                                color: t.ink3,
                                height: 1.5,
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: rooms.length,
                          separatorBuilder: (_, __) =>
                              Divider(height: 1, color: t.hair2),
                          itemBuilder: (_, i) => _RoomListTile(
                            room: rooms[i],
                            selected: rooms[i].id == activeRoomId,
                            viewerId: viewerId,
                          ),
                        ),
                  loading: () => Center(
                    child: SizedBox(
                      width: 16, height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: t.ink2),
                    ),
                  ),
                  error: (_, __) => Center(
                    child: Text('error loading rooms',
                        style: pulseMono(context, size: 11, color: t.ink3)),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: FloatingActionButton.small(
              tooltip: 'new message',
              backgroundColor: t.ink,
              foregroundColor: t.paper,
              onPressed: () => openComposeDmSheet(context),
              child: const Icon(Icons.edit_outlined, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoomListTile extends StatelessWidget {
  const _RoomListTile({
    required this.room,
    required this.selected,
    required this.viewerId,
  });

  final GChatRoomSummaryData room;
  final bool selected;
  final String? viewerId;

  String _title() {
    final tagNames =
        room.tags.map((t) => t.displayName).where((n) => n.isNotEmpty).toList();
    if (tagNames.isNotEmpty) return tagNames.join(' · ');
    final others = room.participants
        .map((p) => p.principal.displayName)
        .where((n) => n.isNotEmpty)
        .toList();
    // Drop self when possible. ID matching relies on viewer id being
    // present; if not we just show everyone's names.
    if (viewerId != null) {
      final selfIdx = room.participants.indexWhere(
          (p) => p.principal.id == viewerId);
      if (selfIdx >= 0 && others.length > 1) {
        others.removeAt(selfIdx);
      }
    }
    if (others.isEmpty) return room.isDM ? 'direct message' : 'chat room';
    return others.join(', ');
  }

  String _subtitle() {
    final parsed = DateTime.tryParse(room.lastMessageAt.value);
    if (parsed == null) return '';
    final now = DateTime.now();
    final d = parsed.toLocal();
    final diff = now.difference(d);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Material(
      color: selected ? t.paper : Colors.transparent,
      child: InkWell(
        onTap: () => context.go('/chat/r/${room.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 8, height: 8,
                decoration: BoxDecoration(
                  color: room.isDM ? t.green : t.ink2,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _title(),
                      style: TextStyle(
                        fontFamily: pulseMonoFamily,
                        fontSize: 12,
                        color: t.ink,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      room.isDM ? 'DM · ${_subtitle()}' : _subtitle(),
                      style: pulseMono(context, size: 10, color: t.ink3),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pulls the viewer's principal id from a one-shot Viewer query. Used to
/// compute "others minus me" in room titles. Returns null while loading.
final _viewerIdProvider = FutureProvider.autoDispose<String?>((ref) async {
  final client = ref.watch(ferryClientProvider);
  final resp = await client.request(GViewerReq()).first;
  return resp.data?.viewer?.id;
});

class _ReplyingToPill extends ConsumerWidget {
  const _ReplyingToPill({required this.target});

  final ChatReplyTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        decoration: BoxDecoration(
          color: t.paper2,
          border: Border(left: BorderSide(color: t.ink2, width: 2)),
        ),
        padding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'replying to @${target.authorName}',
                    style: pulseMono(context, size: 10, color: t.ink2),
                  ),
                  Text(
                    target.body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11, color: t.ink2),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 14),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
              tooltip: 'cancel reply',
              onPressed: () =>
                  ref.read(chatReplyTargetProvider.notifier).set(null),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomPlaceholder extends StatelessWidget {
  const _RoomPlaceholder();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Center(
      child: Text(
        'pick a room',
        style: TextStyle(
          fontFamily: pulseMonoFamily,
          fontSize: 12,
          color: t.ink3,
        ),
      ),
    );
  }
}

class _RoomDetail extends ConsumerStatefulWidget {
  const _RoomDetail({required this.roomId});

  final String roomId;

  @override
  ConsumerState<_RoomDetail> createState() => _RoomDetailState();
}

class _RoomDetailState extends ConsumerState<_RoomDetail> {
  final _controller = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final body = _controller.text.trim();
    if (body.isEmpty) return;
    final client = ref.read(ferryClientProvider);
    final store = ref.read(chatCacheStoreProvider);
    final replyTarget = ref.read(chatReplyTargetProvider);
    final viewerId = await ref.read(_viewerIdProvider.future);
    final viewerName = await client
        .request(GViewerReq())
        .first
        .then((r) => r.data?.viewer?.displayName ?? 'you');
    final tempId = 'opt-msg:${DateTime.now().microsecondsSinceEpoch}';
    final optimistic = _buildOptimisticMessage(
      id: tempId,
      body: body,
      viewerId: viewerId ?? 'optimistic-author',
      viewerName: viewerName,
      replyTarget: replyTarget,
    );
    if (optimistic != null) {
      await store.insertOptimisticMessage(
          roomId: widget.roomId, node: optimistic);
    }
    _controller.clear();
    ref.read(chatReplyTargetProvider.notifier).set(null);
    if (!mounted) return;
    setState(() => _busy = true);

    final req = GSendMessageReq(
      (b) {
        b
          ..vars.input.roomId = widget.roomId
          ..vars.input.body = body;
        if (replyTarget != null) {
          b.vars.input.replyTo = replyTarget.messageId;
        }
      },
    );
    final resp = await client.request(req).first;
    if (!mounted) return;
    setState(() => _busy = false);
    if (resp.hasErrors) {
      await store.dropOptimisticMessage(
          roomId: widget.roomId, tempId: tempId);
      await ref.read(outboxDatabaseProvider).enqueue('sendMessage', {
        'roomId': widget.roomId,
        'body': body,
        if (replyTarget != null) 'replyTo': replyTarget.messageId,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Message queued — will retry')),
      );
      return;
    }
    final sent = resp.data?.sendMessage;
    if (sent != null) {
      final node = GMessageSummaryData.fromJson(sent.toJson());
      if (node != null) {
        await store.resolveOptimisticMessage(
          roomId: widget.roomId, tempId: tempId, realNode: node);
      }
    }
  }

  /// Hand-rolls a MessageSummary shape so the optimistic row renders
  /// identically to a server-confirmed one. Mentions / referencedTags
  /// stay empty — the real row arriving via MessageAdded will overwrite.
  GMessageSummaryData? _buildOptimisticMessage({
    required String id,
    required String body,
    required String viewerId,
    required String viewerName,
    required ChatReplyTarget? replyTarget,
  }) {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    final json = <String, dynamic>{
      '__typename': 'Message',
      'id': id,
      'body': body,
      'createdAt': nowIso,
      'editedAt': null,
      'deletedAt': null,
      'author': {
        '__typename': 'User',
        'id': viewerId,
        'displayName': viewerName,
        'homeTag': null,
      },
      'mentions': <Map<String, dynamic>>[],
      'referencedTags': <Map<String, dynamic>>[],
      'replyTo': replyTarget == null
          ? null
          : {
              '__typename': 'Message',
              'id': replyTarget.messageId,
              'body': replyTarget.body,
              'createdAt': nowIso,
              'author': {
                '__typename': 'User',
                'id': 'reply-author-placeholder',
                'displayName': replyTarget.authorName,
                'homeTag': null,
              },
            },
    };
    return GMessageSummaryData.fromJson(json);
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '··';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  String _shortTime(String iso) {
    final parsed = DateTime.tryParse(iso);
    if (parsed == null) return '';
    final local = parsed.toLocal();
    return '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
  }

  String _dayLabel(DateTime d) {
    final today = DateTime.now();
    if (d.year == today.year && d.month == today.month && d.day == today.day) {
      return 'TODAY';
    }
    final yesterday = today.subtract(const Duration(days: 1));
    if (d.year == yesterday.year &&
        d.month == yesterday.month &&
        d.day == yesterday.day) {
      return 'YESTERDAY';
    }
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(messageAddedListenerProvider(widget.roomId), (_, __) {});

    final t = context.tokens;
    final roomAsync = ref.watch(cachedChatRoomProvider(widget.roomId));
    final cached = roomAsync.asData?.value;
    final messages = cached?.messages ?? const [];
    final replyTarget = ref.watch(chatReplyTargetProvider);
    if (cached == null && roomAsync.isLoading) {
      return Center(
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2, color: t.ink2),
        ),
      );
    }
    // Build day-grouped widget list.
    final children = <Widget>[];
    DateTime? lastDay;
    for (final node in messages) {
      final created = DateTime.tryParse(node.createdAt.value);
      if (created != null) {
        final day = DateTime(created.year, created.month, created.day);
        if (lastDay == null || day != lastDay) {
          children.add(PulseDayDivider(label: _dayLabel(day)));
          lastDay = day;
        }
      }
      final replyTo = node.replyTo == null
          ? null
          : (
              author: node.replyTo!.author.displayName,
              body: node.replyTo!.body,
            );
      children.add(PulseChatMsg(
        who: node.author.displayName,
        whoSlug: node.author.homeTag?.slug,
        initials: _initials(node.author.displayName),
        text: node.body,
        when: _shortTime(node.createdAt.value),
        edited: node.editedAt != null,
        replyTo: replyTo,
        onLongPress: () => showMessageActionsSheet(
          context: context,
          ref: ref,
          roomId: widget.roomId,
          message: node,
          room: cached?.summary,
        ),
        onSecondaryTap: () => showMessageActionsSheet(
          context: context,
          ref: ref,
          roomId: widget.roomId,
          message: node,
          room: cached?.summary,
        ),
      ));
    }
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          decoration: BoxDecoration(
            color: t.paper,
            border: Border(bottom: BorderSide(color: t.hair2)),
          ),
          child: Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: t.green,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: t.greenSoft,
                      blurRadius: 0,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'live',
                style: pulseMono(context, size: 11, color: t.ink2),
              ),
              const SizedBox(width: 12),
              Text(
                '${messages.length} messages',
                style: pulseMono(context, size: 11, color: t.ink3),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: children,
          ),
        ),
        // Composer
        Container(
          decoration: BoxDecoration(
            color: t.paper,
            border: Border(top: BorderSide(color: t.hair2)),
          ),
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (replyTarget != null)
                _ReplyingToPill(target: replyTarget),
              MarkdownComposer(
                controller: _controller,
                textStyle: TextStyle(fontSize: 12, color: t.ink),
                hintText: 'message…',
                minLines: 1,
                maxLines: null,
                onSubmitted: (_) => _send(),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '@ # / promote',
                    style: pulseMono(context, size: 10, color: t.ink3),
                  ),
                  const Spacer(),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 32, minHeight: 32),
                    onPressed: _busy ? null : _send,
                    icon: _busy
                        ? SizedBox(
                            height: 14,
                            width: 14,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: t.ink2),
                          )
                        : Icon(Icons.send, size: 16, color: t.ink),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
