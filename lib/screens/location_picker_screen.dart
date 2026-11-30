import 'dart:async';

import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../data/events.dart';
import '../l10n/app_localizations.dart';

/// Pick a point: search an address or tap the map. Returns a [Place].
class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({super.key, this.initial});
  final Place? initial;
  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  MapLibreMapController? _map;
  bool _styleReady = false;
  Place? _place;
  List<Place> _results = [];
  final _q = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _place = widget.initial;
  }

  Future<void> _showMarker() async {
    final m = _map;
    if (m == null || !_styleReady || _place == null) return;
    await m.clearCircles();
    await m.addCircle(CircleOptions(
      geometry: LatLng(_place!.lat, _place!.lng),
      circleRadius: 10,
      circleColor: '#7B2FF7',
      circleStrokeColor: '#FFFFFF',
      circleStrokeWidth: 3,
    ));
  }

  void _select(Place p, {bool move = true}) {
    setState(() {
      _place = p;
      _results = [];
    });
    FocusScope.of(context).unfocus();
    if (move) _map?.animateCamera(CameraUpdate.newLatLngZoom(LatLng(p.lat, p.lng), 15));
    _showMarker();
  }

  void _search(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 900), () async {
      final r = await geocode(context, q);
      if (mounted) setState(() => _results = r);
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
    final start = _place != null ? LatLng(_place!.lat, _place!.lng) : const LatLng(31.5, 34.9);
    return Scaffold(
      appBar: AppBar(
        title: Text(t.pickLocation),
        actions: [
          TextButton(
            onPressed: _place == null ? null : () => Navigator.pop(context, _place),
            child: Text(t.confirm),
          ),
        ],
      ),
      body: Stack(children: [
        MapLibreMap(
          styleString: mapStyle,
          initialCameraPosition: CameraPosition(target: start, zoom: _place != null ? 14 : 6.5),
          onMapCreated: (c) => _map = c,
          onStyleLoadedCallback: () {
            _styleReady = true;
            _showMarker();
          },
          onMapClick: (_, latLng) => _select(
              Place('${latLng.latitude.toStringAsFixed(5)}, ${latLng.longitude.toStringAsFixed(5)}',
                  latLng.latitude, latLng.longitude,
                  city: _place?.city),
              move: false),
        ),
        Positioned(
          top: 8,
          left: 8,
          right: 8,
          child: Column(children: [
            SearchBar(
              controller: _q,
              hintText: t.searchAddress,
              leading: const Icon(Icons.search),
              onChanged: _search,
            ),
            if (_results.isNotEmpty)
              Card(
                child: Column(children: [
                  for (final p in _results)
                    ListTile(
                      leading: const Icon(Icons.place_outlined),
                      title: Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                      onTap: () => _select(p),
                    ),
                ]),
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Chip(label: Text(t.tapMapToPick)),
              ),
          ]),
        ),
        if (_place != null)
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.place, color: Color(0xFF7B2FF7)),
                title: Text(_place!.name, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            ),
          ),
      ]),
    );
  }
}
