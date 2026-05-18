import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ferry_client.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/devices.data.gql.dart';
import '../../graphql/operations/__generated__/devices.req.gql.dart';
import '../../graphql/__generated__/schema.schema.gql.dart';

/// Settings → Notifications → Devices. Lists each registered device and
/// lets the user route per-reason pushes to specific devices (e.g. DMs
/// to the phone, mentions to the laptop). PUSH-only — INBOX/REALTIME
/// remain principal-wide in Phase 1.
class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(ferryClientProvider);
    final t = context.tokens;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Text('DEVICES', style: pulseMono(context, size: 12)),
      ),
      body: StreamBuilder(
        stream: client.request(GMyDevicesReq()),
        builder: (context, snap) {
          final devices = snap.data?.data?.myDevices;
          if (devices == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (devices.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  'No devices registered.\n\nMobile and web clients register '
                  'automatically on first launch when push is enabled.',
                  textAlign: TextAlign.center,
                  style: pulseMono(context, size: 11, color: t.ink3),
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: devices.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) => _DeviceCard(device: devices[i]),
          );
        },
      ),
    );
  }
}

class _DeviceCard extends ConsumerWidget {
  const _DeviceCard({required this.device});
  final GDeviceFields device;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final client = ref.watch(ferryClientProvider);
    final label = device.displayName ?? _autoLabel(device);
    return Card(
      color: t.paper2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_iconFor(device.platform), size: 16, color: t.ink2),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(label,
                      style: pulseMono(context,
                          size: 13, weight: FontWeight.w600)),
                ),
                if (device.isCurrentDevice)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: t.hair,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text('this device',
                        style: pulseMono(context, size: 9)),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text('Last seen ${device.lastSeenAt.value}',
                style: pulseMono(context, size: 10, color: t.ink3)),
            const SizedBox(height: 8),
            SwitchListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text('Push enabled on this device',
                  style: pulseMono(context, size: 11)),
              value: device.pushEnabled,
              onChanged: (v) => _setEnabled(client, device.id, v),
            ),
            const SizedBox(height: 4),
            Text('Reasons',
                style: pulseMono(context,
                    size: 10, color: t.ink2, weight: FontWeight.w600)),
            const SizedBox(height: 4),
            _filterTile(
                context, 'Mention', device.pushFilter.mention,
                (v) => _setFilter(client, device.id, mention: v)),
            _filterTile(
                context, 'Assignment', device.pushFilter.assignment,
                (v) => _setFilter(client, device.id, assignment: v)),
            _filterTile(
                context, 'Watcher', device.pushFilter.watcher,
                (v) => _setFilter(client, device.id, watcher: v)),
            _filterTile(
                context, 'Tag subscription',
                device.pushFilter.tagSubscription,
                (v) => _setFilter(client, device.id, tagSubscription: v)),
            _filterTile(
                context, 'DM', device.pushFilter.dm,
                (v) => _setFilter(client, device.id, dm: v)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => _showRename(context, ref, device),
                  child: Text('Rename', style: pulseMono(context, size: 10)),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.logout, size: 14),
                  label: Text('Unregister',
                      style: pulseMono(context, size: 10)),
                  onPressed: () => client
                      .request(GUnregisterDeviceReq(
                          (b) => b..vars.deviceId = device.id))
                      .first,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterTile(BuildContext context, String label, bool v,
          void Function(bool) onChange) =>
      SwitchListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(label, style: pulseMono(context, size: 11)),
        value: v,
        onChanged: onChange,
      );

  void _setEnabled(dynamic client, String id, bool v) {
    final req = GSetDevicePushPrefsReq(
      (b) => b
        ..vars.input.deviceId = id
        ..vars.input.pushEnabled = v,
    );
    client.request(req).first;
  }

  void _setFilter(
    dynamic client,
    String id, {
    bool? assignment,
    bool? mention,
    bool? watcher,
    bool? tagSubscription,
    bool? dm,
  }) {
    final filter = GReasonPushFilterInput(
      (b) => b
        ..assignment = assignment
        ..mention = mention
        ..watcher = watcher
        ..tagSubscription = tagSubscription
        ..dm = dm,
    );
    final req = GSetDevicePushPrefsReq(
      (b) => b
        ..vars.input.deviceId = id
        ..vars.input.pushFilter.replace(filter),
    );
    client.request(req).first;
  }

  void _showRename(BuildContext context, WidgetRef ref, GDeviceFields d) {
    final controller = TextEditingController(text: d.displayName ?? '');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename device'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'My Phone'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isEmpty) return;
                ref.read(ferryClientProvider)
                    .request(GRenameDeviceReq(
                      (b) => b
                        ..vars.deviceId = d.id
                        ..vars.displayName = name,
                    ))
                    .first;
                Navigator.of(ctx).pop();
              },
              child: const Text('Save')),
        ],
      ),
    );
  }

  String _autoLabel(GDeviceFields d) {
    final base = switch (d.platform) {
      GDevicePlatform.IOS => 'iOS',
      GDevicePlatform.ANDROID => 'Android',
      GDevicePlatform.WEB => 'Web',
      _ => 'Device',
    };
    return '$base ($d.id)';
  }

  IconData _iconFor(GDevicePlatform p) => switch (p) {
        GDevicePlatform.IOS => Icons.phone_iphone,
        GDevicePlatform.ANDROID => Icons.phone_android,
        GDevicePlatform.WEB => Icons.computer,
        _ => Icons.device_unknown,
      };
}
