import 'package:flutter/material.dart';

import '../../features/mention_preview/mention_hoverable.dart';
import '../tokens.dart';
import '../typography.dart';
import 'pulse_markdown_body.dart';
import 'pulse_avatar.dart';

/// Chat message matching `.hf-msg`.
class PulseChatMsg extends StatelessWidget {
  const PulseChatMsg({
    super.key,
    required this.who,
    required this.initials,
    required this.text,
    this.whoSlug,
    this.when,
    this.promoted = false,
    this.promotedNote,
    this.edited = false,
    this.replyTo,
    this.onLongPress,
    this.onSecondaryTap,
  });

  final String who;
  final String initials;
  final String text;

  /// User-tag slug of the author; when set, the avatar + name group
  /// becomes hoverable (pops a [MentionHoverCard]).
  final String? whoSlug;
  final String? when;
  final bool promoted;
  final String? promotedNote;

  /// `true` when the server-side row has a non-null editedAt — renders
  /// a small "edited" hint after the timestamp.
  final bool edited;

  /// When set, a quote bubble is rendered above the body showing the
  /// message this one replies to.
  final ({String author, String body})? replyTo;

  /// Long-press (mobile) and secondary-tap (desktop) hooks. Used by the
  /// chat pane to open the message actions sheet.
  final VoidCallback? onLongPress;
  final VoidCallback? onSecondaryTap;

  Widget _wrapAvatar(Widget child) {
    if (whoSlug == null || whoSlug!.isEmpty) return child;
    return MentionHoverable.user(slug: whoSlug!, child: child);
  }

  Widget _wrapName(Widget child) {
    if (whoSlug == null || whoSlug!.isEmpty) return child;
    return MentionHoverable.user(slug: whoSlug!, child: child);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final body = Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _wrapAvatar(PulseAvatar(initials: initials)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    _wrapName(
                      Text(who,
                          style: TextStyle(
                            fontFamily: pulseMonoFamily,
                            fontSize: 10.5,
                            color: t.ink,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                          )),
                    ),
                    if (when != null) ...[
                      const SizedBox(width: 6),
                      Text(when!,
                          style: TextStyle(
                            fontFamily: pulseMonoFamily,
                            fontSize: 10.5,
                            color: t.ink3,
                            height: 1.2,
                          )),
                    ],
                    if (edited) ...[
                      const SizedBox(width: 6),
                      Text('(edited)',
                          style: TextStyle(
                            fontFamily: pulseMonoFamily,
                            fontSize: 10,
                            color: t.ink3,
                            fontStyle: FontStyle.italic,
                            height: 1.2,
                          )),
                    ],
                  ],
                ),
                if (replyTo != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: t.paper2,
                        border: Border(
                            left: BorderSide(color: t.ink2, width: 2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('@${replyTo!.author}',
                              style: TextStyle(
                                fontFamily: pulseMonoFamily,
                                fontSize: 10,
                                color: t.ink2,
                                fontWeight: FontWeight.w600,
                              )),
                          Text(
                            replyTo!.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 11, color: t.ink2),
                          ),
                        ],
                      ),
                    ),
                  ),
                Container(
                  margin: const EdgeInsets.only(top: 1),
                  padding: promoted
                      ? const EdgeInsets.fromLTRB(6, 4, 6, 4)
                      : EdgeInsets.zero,
                  decoration: promoted
                      ? BoxDecoration(
                          color: t.paper2,
                          border:
                              Border(left: BorderSide(color: t.ink, width: 2)),
                        )
                      : null,
                  child: PulseMarkdownBody(data: text, compact: true),
                ),
                if (promoted) ...[
                  const SizedBox(height: 2),
                  Text(
                    '↗ promoted to post${promotedNote != null ? ' · $promotedNote' : ''}',
                    style: TextStyle(
                      fontFamily: pulseMonoFamily,
                      fontSize: 10,
                      color: t.greenInk,
                      height: 1.2,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    if (onLongPress == null && onSecondaryTap == null) return body;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: onLongPress,
      onSecondaryTap: onSecondaryTap,
      child: body,
    );
  }
}
