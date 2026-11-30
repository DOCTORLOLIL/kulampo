import 'dart:convert';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import 'artists.dart';

SupabaseClient get _db => Supabase.instance.client;

const mapStyle = 'https://tiles.openfreemap.org/styles/liberty';
const eventCols = '*, artists(id, name, avatar_url, verified, owner_id)';
const eventKinds = ['show', 'lecture', 'conference', 'meeting', 'other'];

String kindName(AppLocalizations t, String k) => switch (k) {
      'lecture' => t.kindLecture,
      'conference' => t.kindConference,
      'meeting' => t.kindMeeting,
      'other' => t.kindOther,
      _ => t.kindShow,
    };

String get _nowIso => DateTime.now().toUtc().subtract(const Duration(hours: 3)).toIso8601String();

Future<List<Map<String, dynamic>>> loadArtistEvents(String artistId) async => List<Map<String, dynamic>>.from(
    await _db.from('events').select(eventCols).eq('artist_id', artistId).gte('starts_at', _nowIso).order('starts_at'));

Future<List<Map<String, dynamic>>> loadMyArtistsEvents() async {
  final ids = await loadMyFollowIds();
  if (ids.isEmpty) return [];
  return List<Map<String, dynamic>>.from(await _db
      .from('events')
      .select(eventCols)
      .inFilter('artist_id', ids.toList())
      .gte('starts_at', _nowIso)
      .order('starts_at')
      .limit(200));
}

/// Upcoming events within [km] of a point (filtered on the device; fine for the first version).
Future<List<Map<String, dynamic>>> loadEventsNear(double lat, double lng, double km) async {
  final rows = List<Map<String, dynamic>>.from(await _db
      .from('events')
      .select(eventCols)
      .gte('starts_at', _nowIso)
      .not('lat', 'is', null)
      .order('starts_at')
      .limit(500));
  for (final e in rows) {
    e['_km'] = distanceKm(lat, lng, (e['lat'] as num).toDouble(), (e['lng'] as num).toDouble());
  }
  return rows.where((e) => (e['_km'] as double) <= km).toList();
}

Future<void> saveEvent(Map<String, dynamic> data, {String? id}) =>
    id == null ? _db.from('events').insert(data) : _db.from('events').update(data).eq('id', id);

Future<void> deleteEvent(String id) => _db.from('events').delete().eq('id', id);

double distanceKm(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371.0;
  double rad(double d) => d * pi / 180;
  final dLat = rad(lat2 - lat1), dLon = rad(lon2 - lon1);
  final a = sin(dLat / 2) * sin(dLat / 2) + cos(rad(lat1)) * cos(rad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
  return 2 * r * asin(sqrt(a));
}

/// Asks permission only when called. Returns null if denied / off.
Future<Position?> myPosition() async {
  if (!await Geolocator.isLocationServiceEnabled()) return null;
  var p = await Geolocator.checkPermission();
  if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
  if (p == LocationPermission.denied || p == LocationPermission.deniedForever) return null;
  return Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium));
}

class Place {
  Place(this.name, this.lat, this.lng, {this.city});
  final String name;
  final double lat, lng;
  final String? city;
}

/// Address / city search with OpenStreetMap Nominatim (free, max ~1 request per second).
Future<List<Place>> geocode(BuildContext context, String q) async {
  if (q.trim().length < 2) return [];
  final lang = Localizations.localeOf(context).languageCode;
  final uri = Uri.https('nominatim.openstreetmap.org', '/search',
      {'q': q.trim(), 'format': 'jsonv2', 'limit': '6', 'addressdetails': '1', 'accept-language': lang});
  final res = await http.get(uri, headers: {'User-Agent': 'Kulampo/1.0 (https://kulampo.biz)'});
  if (res.statusCode != 200) return [];
  final list = jsonDecode(res.body) as List;
  return [
    for (final r in list)
      Place(
        r['display_name'] as String,
        double.parse(r['lat'] as String),
        double.parse(r['lon'] as String),
        city: (r['address']?['city'] ?? r['address']?['town'] ?? r['address']?['village']) as String?,
      ),
  ];
}
