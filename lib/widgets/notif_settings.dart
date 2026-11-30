import 'package:flutter/material.dart';

import '../data/events.dart';
import '../data/notifications.dart';
import '../l10n/app_localizations.dart';
import '../screens/location_picker_screen.dart';

/// Per-artist notification toggles (bottom sheet).
Future<void> showFollowNotifSettings(BuildContext context, String artistId) async {
  final s = await loadFollowSettings(artistId);
  if (s == null || !context.mounted) return;
  final v = Map<String, dynamic>.from(s);
  await showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (c) {
      final t = AppLocalizations.of(c)!;
      return StatefulBuilder(builder: (c, set) {
        void toggle(String k, bool x) {
          set(() => v[k] = x);
          saveFollowSettings(artistId, {k: x});
        }

        return SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(t.notifSettings, style: Theme.of(c).textTheme.titleLarge),
            SwitchListTile(
              title: Text(t.notifPosts),
              value: v['notify_posts'] == true,
              onChanged: (x) => toggle('notify_posts', x),
            ),
            SwitchListTile(
              title: Text(t.notifEvents),
              value: v['notify_events'] == true,
              onChanged: (x) => toggle('notify_events', x),
            ),
            SwitchListTile(
              title: Text(t.onlyMyRegion),
              value: v['events_region_only'] == true,
              onChanged: v['notify_events'] == true ? (x) => toggle('events_region_only', x) : null,
            ),
            if (v['events_region_only'] == true) const MyRegionTile(),
            const SizedBox(height: 8),
          ]),
        );
      });
    },
  );
}

/// "My area": a point + radius used for "events only in my area".
class MyRegionTile extends StatefulWidget {
  const MyRegionTile({super.key});
  @override
  State<MyRegionTile> createState() => _MyRegionTileState();
}

class _MyRegionTileState extends State<MyRegionTile> {
  Map<String, dynamic>? _home;

  @override
  void initState() {
    super.initState();
    loadMyHome().then((h) => mounted ? setState(() => _home = h ?? {}) : null);
  }

  Future<void> _pick() async {
    final h = _home;
    final p = await Navigator.push<Place>(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          initial: h?['home_lat'] == null
              ? null
              : Place(h!['region'] ?? '', (h['home_lat'] as num).toDouble(), (h['home_lng'] as num).toDouble()),
        ),
      ),
    );
    if (p == null) return;
    final v = {'home_lat': p.lat, 'home_lng': p.lng, 'region': p.city ?? p.name.split(',').first};
    await saveMyHome(v);
    if (mounted) setState(() => _home = {...?_home, ...v});
  }

  Future<void> _radius(int km) async {
    setState(() => _home = {...?_home, 'home_radius_km': km});
    await saveMyHome({'home_radius_km': km});
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = _home;
    if (h == null) return const SizedBox(height: 48);
    final set = h['home_lat'] != null;
    final km = h['home_radius_km'] as int? ?? 50;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      ListTile(
        leading: const Icon(Icons.home_work_outlined),
        title: Text(t.myRegion),
        subtitle: Text(set ? (h['region'] as String? ?? '') : t.myRegionNotSet),
        onTap: _pick,
      ),
      if (set)
        Wrap(spacing: 8, children: [
          for (final r in [10, 25, 50, 100])
            ChoiceChip(label: Text(t.withinKm(r)), selected: km == r, onSelected: (_) => _radius(r)),
        ]),
    ]);
  }
}
