import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/ferry_client.dart';
import '../../design/tokens.dart';
import '../../design/typography.dart';
import '../../graphql/operations/__generated__/chat.req.gql.dart';
import '../../graphql/operations/__generated__/search.req.gql.dart';

/// Opens a modal sheet for starting a new DM. Searches users as the
/// caller types; tapping a row creates (or finds) the DM and routes to
/// it. Currently single-select — group DMs go via the addParticipant
/// flow inside an existing room.
Future<void> openComposeDmSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    builder: (_) => const SafeArea(child: _ComposeDmSheet()),
  );
}

class _ComposeDmSheet extends ConsumerStatefulWidget {
  const _ComposeDmSheet();

  @override
  ConsumerState<_ComposeDmSheet> createState() => _ComposeDmSheetState();
}

class _ComposeDmSheetState extends ConsumerState<_ComposeDmSheet> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _query = '';
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 180), () {
      if (!mounted) return;
      setState(() => _query = value.trim());
    });
  }

  Future<void> _open(String userId) async {
    if (_busy) return;
    setState(() => _busy = true);
    final client = ref.read(ferryClientProvider);
    try {
      final req = GCreateDMReq(
        (b) => b..vars.input.participantIds.add(userId),
      );
      final resp = await client.request(req).first;
      if (!mounted) return;
      if (resp.hasErrors || resp.data == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Could not start DM')));
        return;
      }
      final id = resp.data!.createDM.id;
      Navigator.of(context).pop();
      context.go('/chat/r/$id');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: EdgeInsets.only(
        left: 12, right: 12, top: 8,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 4, width: 36,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: t.hair2,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text('new message',
              style: pulseMono(context, size: 11, color: t.ink3)),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'search users…',
              isDense: true,
              border: OutlineInputBorder(),
            ),
            onChanged: _onChanged,
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 280,
            child: _query.isEmpty
                ? Center(
                    child: Text(
                      'type to search',
                      style: pulseMono(context, size: 11, color: t.ink3),
                    ),
                  )
                : _ResultsList(query: _query, onTap: _open, busy: _busy),
          ),
        ],
      ),
    );
  }
}

class _ResultsList extends ConsumerWidget {
  const _ResultsList({
    required this.query,
    required this.onTap,
    required this.busy,
  });

  final String query;
  final void Function(String userId) onTap;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final client = ref.watch(ferryClientProvider);
    final req = GSearchUsersReq(
      (b) => b
        ..vars.query = query
        ..vars.first = 20,
    );
    return StreamBuilder(
      stream: client.request(req),
      builder: (context, snap) {
        final data = snap.data?.data;
        if (data == null) {
          return Center(
            child: SizedBox(
              width: 16, height: 16,
              child: CircularProgressIndicator(strokeWidth: 2, color: t.ink2),
            ),
          );
        }
        final users = data.searchUsers;
        if (users.isEmpty) {
          return Center(
            child: Text('no matches',
                style: pulseMono(context, size: 11, color: t.ink3)),
          );
        }
        return ListView.separated(
          itemCount: users.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: t.hair2),
          itemBuilder: (_, i) {
            final u = users[i];
            return ListTile(
              dense: true,
              title: Text(u.displayName,
                  style: TextStyle(fontSize: 13, color: t.ink)),
              subtitle: u.homeTag != null
                  ? Text('@${u.homeTag!.slug}',
                      style: pulseMono(context, size: 10, color: t.ink3))
                  : null,
              enabled: !busy,
              onTap: () => onTap(u.id),
            );
          },
        );
      },
    );
  }
}
