import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ferry_client.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/notification_preferences.data.gql.dart';
import '../../graphql/operations/__generated__/notification_preferences.req.gql.dart';

/// Settings → Notifications → Tag overrides. Renders one row per saved
/// data. Tapping a row opens an inline editor — for Phase 1 we just
/// show the current state with quick toggles for the three boolean
/// dimensions (cascade, force_mute, bypass_dnd) and per-reason channel
/// switches. Full per-tag matrix editing reuses the mutation contract;
/// for the MVP we keep the surface compact.
class TagNotificationOverridesScreen extends ConsumerWidget {
  const TagNotificationOverridesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(ferryClientProvider);
    final t = context.tokens;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Text('TAG OVERRIDES', style: pulseMono(context, size: 12)),
      ),
      body: StreamBuilder(
        stream: client.request(GMyTagNotificationOverridesReq()),
        builder: (context, snap) {
          final overrides = snap.data?.data?.myTagNotificationOverrides;
          if (overrides == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (overrides.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  'No tag overrides yet.\n\nFrom a tag\'s detail page, open '
                  '"Notification settings for this tag" to add one.',
                  textAlign: TextAlign.center,
                  style: pulseMono(context, size: 11, color: t.ink3),
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: overrides.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) =>
                _OverrideCard(data: overrides[i]),
          );
        },
      ),
    );
  }
}

class _OverrideCard extends ConsumerWidget {
  const _OverrideCard({required this.data});
  final GTagNotificationOverrideFields data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final client = ref.watch(ferryClientProvider);
    return Card(
      color: t.paper2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data.tag.path,
                style: pulseMono(context, size: 13, weight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
              '${data.cascade ? "Cascades to descendants" : "This tag only"}'
              '${data.forceMute ? " · Force-muted" : ""}'
              '${data.bypassDnd ? " · Bypasses DND" : ""}',
              style: pulseMono(context, size: 10, color: t.ink3),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _flag('Cascade', data.cascade,
                    (v) => _setFlag(client, data.tag.id, cascade: v)),
                _flag('Force mute', data.forceMute,
                    (v) => _setFlag(client, data.tag.id, forceMute: v)),
                _flag('Bypass DND', data.bypassDnd,
                    (v) => _setFlag(client, data.tag.id, bypassDnd: v)),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                icon: const Icon(Icons.delete_outline, size: 14),
                label: Text('Clear override',
                    style: pulseMono(context, size: 10)),
                onPressed: () => client
                    .request(GClearTagNotificationOverrideReq(
                        (b) => b..vars.tagId = data.tag.id))
                    .first,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _flag(String label, bool value, void Function(bool) onChange) =>
      FilterChip(
        label: Text(label),
        selected: value,
        onSelected: onChange,
      );

  void _setFlag(
    dynamic client,
    String tagID, {
    bool? cascade,
    bool? forceMute,
    bool? bypassDnd,
  }) {
    final req = GSetTagNotificationOverrideReq(
      (b) => b
        ..vars.input.tagId = tagID
        ..vars.input.cascade = cascade
        ..vars.input.forceMute = forceMute
        ..vars.input.bypassDnd = bypassDnd,
    );
    client.request(req).first;
  }
}
