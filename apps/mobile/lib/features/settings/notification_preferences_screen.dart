import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/ferry_client.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/__generated__/schema.schema.gql.dart';
import '../../graphql/operations/__generated__/notification_preferences.data.gql.dart';
import '../../graphql/operations/__generated__/notification_preferences.req.gql.dart';

/// Settings → Notifications → Defaults. Renders the global (reason ×
/// channel) matrix plus quiet-hours and snooze controls. Per-tag and
/// per-device overrides live behind their own screens, linked here.
class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(ferryClientProvider);
    final t = context.tokens;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Text('NOTIFICATIONS', style: pulseMono(context, size: 12)),
      ),
      body: StreamBuilder(
        stream: client.request(GMyNotificationPreferencesReq()),
        builder: (context, snap) {
          final prefs = snap.data?.data?.myNotificationPreferences;
          if (prefs == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Defaults',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Applies to every notification unless a tag override or '
                'per-device setting says otherwise. INBOX = appears in your '
                'inbox list, REALTIME = in-app toast, PUSH = mobile push.',
                style: TextStyle(
                  fontFamily: pulseMonoFamily,
                  fontSize: 11,
                  color: t.ink3,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              _ReasonRow(
                label: 'Mention',
                prefs: prefs.reasons.mention,
                onChange: (channel, value) => _setReason(
                    client, _ReasonKey.mention, channel, value),
              ),
              _ReasonRow(
                label: 'Assignment',
                prefs: prefs.reasons.assignment,
                onChange: (channel, value) => _setReason(
                    client, _ReasonKey.assignment, channel, value),
              ),
              _ReasonRow(
                label: 'Watcher',
                prefs: prefs.reasons.watcher,
                onChange: (channel, value) => _setReason(
                    client, _ReasonKey.watcher, channel, value),
              ),
              _ReasonRow(
                label: 'Tag subscription',
                prefs: prefs.reasons.tagSubscription,
                onChange: (channel, value) => _setReason(
                    client, _ReasonKey.tagSubscription, channel, value),
              ),
              _ReasonRow(
                label: 'DM',
                prefs: prefs.reasons.dm,
                onChange: (channel, value) => _setReason(
                    client, _ReasonKey.dm, channel, value),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              _SnoozeSection(prefs: prefs),
              const SizedBox(height: 24),
              ListTile(
                title: Text('Tag overrides',
                    style: pulseMono(context, size: 13)),
                subtitle: Text(
                  'Override the matrix for specific tags.',
                  style: pulseMono(context, size: 10, color: t.ink3),
                ),
                trailing: const Icon(Icons.chevron_right, size: 18),
                onTap: () => context.push('/settings/notifications/tags'),
              ),
              ListTile(
                title: Text('Devices',
                    style: pulseMono(context, size: 13)),
                subtitle: Text(
                  'Route which reasons fire on which devices.',
                  style: pulseMono(context, size: 10, color: t.ink3),
                ),
                trailing: const Icon(Icons.chevron_right, size: 18),
                onTap: () => context.push('/settings/notifications/devices'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _setReason(
    dynamic client,
    _ReasonKey key,
    _ChannelKey channel,
    bool value,
  ) {
    final inbox = channel == _ChannelKey.inbox ? value : null;
    final realtime = channel == _ChannelKey.realtime ? value : null;
    final push = channel == _ChannelKey.push ? value : null;
    final cell = GChannelPrefsInput(
      (b) => b
        ..inbox = inbox
        ..realtime = realtime
        ..push = push,
    );
    final reasons = GReasonChannelMatrixInput(
      (b) {
        switch (key) {
          case _ReasonKey.assignment:
            b.assignment.replace(cell);
            break;
          case _ReasonKey.mention:
            b.mention.replace(cell);
            break;
          case _ReasonKey.watcher:
            b.watcher.replace(cell);
            break;
          case _ReasonKey.tagSubscription:
            b.tagSubscription.replace(cell);
            break;
          case _ReasonKey.dm:
            b.dm.replace(cell);
            break;
        }
      },
    );
    final req = GSetNotificationPreferencesReq(
      (b) => b
        ..vars.input.reasons.replace(reasons),
    );
    client.request(req).first;
  }
}

enum _ReasonKey { assignment, mention, watcher, tagSubscription, dm }

enum _ChannelKey { inbox, realtime, push }

class _ReasonRow extends StatelessWidget {
  const _ReasonRow({
    required this.label,
    required this.prefs,
    required this.onChange,
  });

  final String label;
  final GChannelPrefsFields prefs;
  final void Function(_ChannelKey, bool) onChange;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Card(
      color: t.paper2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ExpansionTile(
        title: Text(label, style: pulseMono(context, size: 12)),
        subtitle: Text(_summary(prefs),
            style: pulseMono(context, size: 10, color: t.ink3)),
        childrenPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        children: [
          SwitchListTile(
            dense: true,
            title: Text('Inbox', style: pulseMono(context, size: 11)),
            value: prefs.inbox,
            onChanged: (v) => onChange(_ChannelKey.inbox, v),
          ),
          SwitchListTile(
            dense: true,
            title: Text('In-app realtime', style: pulseMono(context, size: 11)),
            value: prefs.realtime,
            onChanged: (v) => onChange(_ChannelKey.realtime, v),
          ),
          SwitchListTile(
            dense: true,
            title: Text('Mobile push', style: pulseMono(context, size: 11)),
            value: prefs.push,
            onChanged: (v) => onChange(_ChannelKey.push, v),
          ),
        ],
      ),
    );
  }

  String _summary(GChannelPrefsFields p) {
    final on = <String>[];
    if (p.inbox) on.add('inbox');
    if (p.realtime) on.add('realtime');
    if (p.push) on.add('push');
    if (on.isEmpty) return 'all off';
    return on.join(' · ');
  }
}

class _SnoozeSection extends ConsumerWidget {
  const _SnoozeSection({required this.prefs});
  final GNotificationPreferencesFields prefs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final client = ref.watch(ferryClientProvider);
    final until = prefs.snoozedUntil;
    final active = until != null && DateTime.parse(until.value).isAfter(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Snooze',
            style: pulseMono(context,
                size: 11, color: t.ink2, weight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(
          active
              ? 'Paused until ${until.value}'
              : 'Pause realtime + push interrupts for a fixed window. Inbox '
                  'continues to record everything.',
          style: pulseMono(context, size: 10, color: t.ink3),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final m in const [60, 240, 720])
              OutlinedButton(
                onPressed: () => _snooze(client, Duration(minutes: m)),
                child: Text('${m ~/ 60} h',
                    style: pulseMono(context, size: 10)),
              ),
            if (active)
              OutlinedButton(
                onPressed: () => client
                    .request(GCancelSnoozeReq())
                    .first,
                child: Text('Cancel snooze',
                    style: pulseMono(context, size: 10)),
              ),
          ],
        ),
      ],
    );
  }

  void _snooze(dynamic client, Duration d) {
    final until = DateTime.now().add(d).toUtc().toIso8601String();
    final req = GSnoozeNotificationsReq(
      (b) => b..vars.until.replace(GTime(until)),
    );
    client.request(req).first;
  }
}
