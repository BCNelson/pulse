import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/ferry_client.dart';
import '../../design/atoms/mention_avatar.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';
import '../../graphql/operations/__generated__/mention_hover.req.gql.dart';
import '../../graphql/operations/__generated__/viewer.req.gql.dart';
import 'mention_preview_provider.dart';

/// MentionHoverCard renders a compact card with an avatar, display name,
/// and handle for a `@user` or `#tag` mention. A reserved slot at the
/// bottom is intentionally empty in v1 so the layout is ready for
/// description, last-seen, post counts, or other profile info later.
///
/// Data is fetched via the lightweight `MentionHoverUser` /
/// `MentionHoverTag` queries. Ferry caches the response so subsequent
/// hovers on the same mention are instant.
class MentionHoverCard extends ConsumerWidget {
  const MentionHoverCard({super.key, required this.target});

  final MentionPreviewTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (target) {
      final MentionPreviewUserTarget u => _UserHoverBody(slug: u.slug),
      final MentionPreviewTagTarget t => _TagHoverBody(target: t),
    };
  }
}

class _UserHoverBody extends ConsumerWidget {
  const _UserHoverBody({required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(ferryClientProvider);
    return StreamBuilder(
      stream: client.request(
        GMentionHoverUserReq((b) => b..vars.slug = slug),
      ),
      builder: (context, snap) {
        final user = snap.data?.data?.userByHandle;
        if (snap.data == null) {
          return _HoverFrame(
            avatar: MentionAvatar.user(displayName: slug),
            title: '@$slug',
            subtitle: 'loading…',
          );
        }
        if (user == null) {
          return _HoverFrame(
            avatar: MentionAvatar.user(displayName: slug),
            title: '@$slug',
            subtitle: 'no longer available',
          );
        }
        return _HoverFrame(
          avatar: MentionAvatar.user(displayName: user.displayName),
          title: user.displayName,
          subtitle: user.homeTag != null ? '@${user.homeTag!.slug}' : null,
          actionsSlot: _MessageActionSlot(userId: user.id),
        );
      },
    );
  }
}

/// Renders a "message →" button in the hover card's reserved slot when
/// the displayed user is not the viewer. Tapping it calls createDM and
/// routes to the resulting room — idempotent on the server side, so
/// repeated taps land in the same room.
class _MessageActionSlot extends ConsumerStatefulWidget {
  const _MessageActionSlot({required this.userId});
  final String userId;

  @override
  ConsumerState<_MessageActionSlot> createState() => _MessageActionSlotState();
}

class _MessageActionSlotState extends ConsumerState<_MessageActionSlot> {
  bool _busy = false;

  Future<void> _open() async {
    if (_busy) return;
    setState(() => _busy = true);
    final client = ref.read(ferryClientProvider);
    try {
      final req = GCreateDMReq(
        (b) => b..vars.input.participantIds.add(widget.userId),
      );
      final resp = await client.request(req).first;
      if (!mounted) return;
      if (resp.hasErrors || resp.data == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not start DM')),
        );
        return;
      }
      final id = resp.data!.createDM.id;
      context.go('/chat/r/$id');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final client = ref.watch(ferryClientProvider);
    return StreamBuilder(
      stream: client.request(GViewerReq()),
      builder: (context, snap) {
        final viewer = snap.data?.data?.viewer;
        // Hide the button on self-mention; the hover card's reserved
        // slot is filled with the placeholder text instead.
        if (viewer == null || viewer.id == widget.userId) {
          return _ReservedSlotPlaceholder();
        }
        return SizedBox(
          height: 36,
          child: OutlinedButton.icon(
            onPressed: _busy ? null : _open,
            icon: _busy
                ? SizedBox(
                    width: 12, height: 12,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: t.ink2),
                  )
                : const Icon(Icons.chat_bubble_outline, size: 14),
            label: Text('message →',
                style: pulseMono(context, size: 11, color: t.ink)),
            style: OutlinedButton.styleFrom(
              foregroundColor: t.ink,
              side: BorderSide(color: t.hair),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(t.radius / 2),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ReservedSlotPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      height: 36,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: t.paper2,
        border: Border.all(color: t.hair2),
        borderRadius: BorderRadius.circular(t.radius / 2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        '— that\'s you —',
        style: TextStyle(
          fontSize: 11,
          color: t.ink3,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

class _TagHoverBody extends ConsumerWidget {
  const _TagHoverBody({required this.target});
  final MentionPreviewTagTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(ferryClientProvider);
    return StreamBuilder(
      stream: client.request(
        GMentionHoverTagReq(
          (b) => b..vars.path.replace(target.segments),
        ),
      ),
      builder: (context, snap) {
        final tag = snap.data?.data?.tagBySlugPath;
        if (snap.data == null) {
          return _HoverFrame(
            avatar: MentionAvatar.tag(displayName: target.path),
            title: '#${target.path}',
            subtitle: 'loading…',
          );
        }
        if (tag == null) {
          return _HoverFrame(
            avatar: MentionAvatar.tag(displayName: target.path),
            title: '#${target.path}',
            subtitle: 'archived or removed',
          );
        }
        return _HoverFrame(
          avatar: MentionAvatar.tag(displayName: tag.displayName),
          title: tag.displayName,
          subtitle: '#${tag.path}',
          footnote: tag.parent != null
              ? 'under ${tag.parent!.displayName}'
              : null,
        );
      },
    );
  }
}

/// Shared visual frame so both kinds of hover card line up identically
/// and future additions land in one place. The [reservedSlot] keeps
/// vertical space for description / activity widgets to drop in later.
class _HoverFrame extends StatelessWidget {
  const _HoverFrame({
    required this.avatar,
    required this.title,
    this.subtitle,
    this.footnote,
    this.actionsSlot,
  });

  final Widget avatar;
  final String title;
  final String? subtitle;
  final String? footnote;

  /// Optional widget that replaces the reserved-slot placeholder. Used
  /// by `_UserHoverBody` to surface a Message action.
  final Widget? actionsSlot;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Material(
      color: t.paper,
      elevation: 6,
      borderRadius: BorderRadius.circular(t.radius),
      child: Container(
        width: 260,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        decoration: BoxDecoration(
          border: Border.all(color: t.hair),
          borderRadius: BorderRadius.circular(t.radius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                avatar,
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: t.ink,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: TextStyle(
                            fontFamily: pulseMonoFamily,
                            fontSize: 11,
                            color: t.ink2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (footnote != null) ...[
              const SizedBox(height: 8),
              Text(
                footnote!,
                style: TextStyle(fontSize: 11, color: t.ink3),
              ),
            ],
            // Reserved slot for actions (e.g. Message) or future profile
            // info (description, last-seen, post counts). Sized to ~36 dp
            // so the hover card has a consistent shape today and bodies
            // that land here later don't shift everything around.
            const SizedBox(height: 10),
            actionsSlot ??
                Container(
                  height: 36,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: t.paper2,
                    border: Border.all(color: t.hair2),
                    borderRadius: BorderRadius.circular(t.radius / 2),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '— more info coming soon —',
                    style: TextStyle(
                      fontSize: 11,
                      color: t.ink3,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
