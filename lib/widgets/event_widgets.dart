import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/events.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import '../screens/event_edit_screen.dart';
import 'artist_widgets.dart';

Future<void> _openUrl(String url) async {
  final u = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
  if (u != null) await launchUrl(u, mode: LaunchMode.externalApplication);
}

/// Event row: date badge, title, artist, place, distance, tickets.
class EventTile extends StatelessWidget {
  const EventTile({super.key, required this.event, this.showArtist = true, this.onChanged});
  final Map<String, dynamic> event;
  final bool showArtist;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).toLanguageTag();
    final when = DateTime.parse(event['starts_at'] as String).toLocal();
    final artist = event['artists'] as Map<String, dynamic>? ?? {};
    final place = [event['venue'], event['city']].whereType<String>().where((s) => s.isNotEmpty).join(', ');
    final km = event['_km'] as double?;
    final sub = [
      if (showArtist && artist['name'] != null) artist['name'] as String,
      kindName(t, event['kind'] as String? ?? 'show'),
      if (place.isNotEmpty) place,
      if (km != null) t.kmAway(km.round()),
      DateFormat.Hm(lang).format(when),
    ].join(' · ');
    return ListTile(
      minVerticalPadding: 12,
      onTap: () => showEventSheet(context, event, onChanged: onChanged),
      leading: Container(
        width: 56,
        height: 56,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(12)),
        // FittedBox keeps the date inside the badge even with large phone fonts.
        child: FittedBox(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(DateFormat.MMM(lang).format(when), style: TextStyle(color: cs.onPrimaryContainer, fontSize: 12)),
          Text('${when.day}',
              style: TextStyle(color: cs.onPrimaryContainer, fontSize: 20, fontWeight: FontWeight.bold)),
          ]),
        ),
      ),
      title: Text(event['title'] as String),
      subtitle: Text(sub),
      trailing: event['ticket_url'] != null
          ? IconButton(
              tooltip: t.buyTickets,
              icon: const Icon(Icons.confirmation_number_outlined),
              onPressed: () => _openUrl(event['ticket_url'] as String),
            )
          : null,
    );
  }
}

Future<void> showEventSheet(BuildContext context, Map<String, dynamic> e, {VoidCallback? onChanged}) {
  final t = AppLocalizations.of(context)!;
  final lang = Localizations.localeOf(context).toLanguageTag();
  final when = DateTime.parse(e['starts_at'] as String).toLocal();
  final artist = e['artists'] as Map<String, dynamic>? ?? {};
  final isOwner = can(artist, 'events');
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (c) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(e['title'] as String, style: Theme.of(c).textTheme.headlineSmall),
          const SizedBox(height: 4),
          if (artist['name'] != null)
            InkWell(
              onTap: () => openArtist(c, artist['id'] as String),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(artist['name'] as String, style: TextStyle(color: Theme.of(c).colorScheme.primary)),
              ),
            ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text(DateFormat.yMMMMEEEEd(lang).add_Hm().format(when)),
            subtitle: Text(kindName(t, e['kind'] as String? ?? 'show')),
          ),
          if (e['venue'] != null || e['city'] != null || e['address'] != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.place_outlined),
              title: Text([e['venue'], e['city']].whereType<String>().join(', ')),
              subtitle: e['address'] != null ? Text(e['address'] as String) : null,
            ),
          if (e['notes'] != null) Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(e['notes'] as String)),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (e['ticket_url'] != null)
              FilledButton.icon(
                onPressed: () => _openUrl(e['ticket_url'] as String),
                icon: const Icon(Icons.confirmation_number_outlined),
                label: Text(t.buyTickets),
              ),
            if (e['lat'] != null)
              OutlinedButton.icon(
                onPressed: () => _openUrl('https://www.google.com/maps/dir/?api=1&destination=${e['lat']},${e['lng']}'),
                icon: const Icon(Icons.directions),
                label: Text(t.openInMaps),
              ),
            if (isOwner)
              OutlinedButton.icon(
                onPressed: () async {
                  Navigator.pop(c);
                  final ok = await Navigator.push<bool>(context,
                      MaterialPageRoute(builder: (_) => EventEditScreen(artistId: artist['id'] as String, event: e)));
                  if (ok == true) onChanged?.call();
                },
                icon: const Icon(Icons.edit),
                label: Text(t.editEvent),
              ),
          ]),
        ]),
      ),
    ),
  );
}

/// Map with a purple dot per event. Tapping a dot opens the event. Same data is always available as a list.
class EventsMap extends StatefulWidget {
  const EventsMap({super.key, required this.events, this.center});
  final List<Map<String, dynamic>> events;
  final LatLng? center;
  @override
  State<EventsMap> createState() => _EventsMapState();
}

class _EventsMapState extends State<EventsMap> {
  MapLibreMapController? _map;
  bool _ready = false;

  @override
  void didUpdateWidget(EventsMap old) {
    super.didUpdateWidget(old);
    if (old.events != widget.events) _draw();
  }

  Future<void> _draw() async {
    final m = _map;
    if (m == null || !_ready) return;
    await m.clearCircles();
    for (final e in widget.events.where((e) => e['lat'] != null)) {
      await m.addCircle(
        CircleOptions(
          geometry: LatLng((e['lat'] as num).toDouble(), (e['lng'] as num).toDouble()),
          circleRadius: 9,
          circleColor: '#7B2FF7',
          circleStrokeColor: '#FFFFFF',
          circleStrokeWidth: 2,
        ),
        {'id': e['id']},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MapLibreMap(
      styleString: mapStyle,
      initialCameraPosition: CameraPosition(target: widget.center ?? const LatLng(31.5, 34.9), zoom: widget.center != null ? 10 : 6.5),
      onMapCreated: (c) {
        _map = c;
        c.onCircleTapped.add((circle) {
          final id = circle.data?['id'];
          final e = widget.events.where((x) => x['id'] == id).firstOrNull;
          if (e != null) showEventSheet(context, e);
        });
      },
      onStyleLoadedCallback: () {
        _ready = true;
        _draw();
      },
    );
  }
}
