import 'dart:async';

import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart' show LatLng;

import '../data/events.dart';
import '../l10n/app_localizations.dart';
import '../widgets/event_widgets.dart';

/// Bottom tab: events of my artists / near me, as list or map.
class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});
  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  bool _near = false, _map = false, _loading = true, _denied = false;
  double _km = 25;
  LatLng? _center;
  List<Map<String, dynamic>> _events = [];
  List<Place> _cityResults = [];
  final _city = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    List<Map<String, dynamic>> list = [];
    try {
      if (!_near) {
        list = await loadMyArtistsEvents();
      } else if (_center != null) {
        list = await loadEventsNear(_center!.latitude, _center!.longitude, _km);
      }
    } catch (_) {}
    if (mounted) setState(() {
      _events = list;
      _loading = false;
    });
  }

  Future<void> _useLocation() async {
    final p = await myPosition();
    if (!mounted) return;
    if (p == null) return setState(() => _denied = true);
    _denied = false;
    _center = LatLng(p.latitude, p.longitude);
    _load();
  }

  void _searchCity(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 900), () async {
      final r = await geocode(context, q);
      if (mounted) setState(() => _cityResults = r);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
        child: Row(children: [
          Expanded(
            child: SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: false, label: Text(t.fromMyArtists), icon: const Icon(Icons.favorite_outline)),
                ButtonSegment(value: true, label: Text(t.nearMe), icon: const Icon(Icons.near_me_outlined)),
              ],
              selected: {_near},
              onSelectionChanged: (s) {
                _near = s.first;
                if (_near && _center == null) {
                  setState(() => _events = []);
                  _useLocation();
                } else {
                  _load();
                }
              },
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: _map ? t.listView : t.mapView,
            icon: Icon(_map ? Icons.list : Icons.map_outlined),
            onPressed: () => setState(() => _map = !_map),
          ),
        ]),
      ),
      if (_near) ...[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [
            IconButton.filledTonal(
                tooltip: t.useMyLocation, icon: const Icon(Icons.my_location), onPressed: _useLocation),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _city,
                onChanged: _searchCity,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: t.orSearchCity,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
          ]),
        ),
        if (_denied) Padding(padding: const EdgeInsets.all(8), child: Text(t.locationDenied)),
        for (final p in _cityResults.take(4))
          ListTile(
            dense: true,
            leading: const Icon(Icons.location_city),
            title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () {
              _city.text = p.city ?? p.name.split(',').first;
              _cityResults = [];
              _center = LatLng(p.lat, p.lng);
              FocusScope.of(context).unfocus();
              _load();
            },
          ),
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            children: [
              for (final km in [10.0, 25.0, 50.0, 100.0])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(t.withinKm(km.round())),
                    selected: _km == km,
                    onSelected: (_) {
                      _km = km;
                      _load();
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
      Expanded(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _map
                ? EventsMap(events: _events, center: _center)
                : _events.isEmpty
                    ? Center(child: Text(t.noEvents))
                    : RefreshIndicator(
                        onRefresh: _load,
                        child: ListView(children: [
                          for (final e in _events) EventTile(event: e, onChanged: _load),
                        ]),
                      ),
      ),
    ]);
  }
}
