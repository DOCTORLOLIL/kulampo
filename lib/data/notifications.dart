import 'package:supabase_flutter/supabase_flutter.dart';

SupabaseClient get _db => Supabase.instance.client;
String get _uid => _db.auth.currentUser!.id;

Future<int> unreadCount() async {
  final res = await _db
      .from('notifications')
      .select('id')
      .eq('user_id', _uid)
      .isFilter('read_at', null)
      .count(CountOption.exact);
  return res.count;
}

Future<List<Map<String, dynamic>>> loadNotifications() async => List<Map<String, dynamic>>.from(await _db
    .from('notifications')
    .select('*, artists(id, name, avatar_url, verified, owner_id), events(*)')
    .eq('user_id', _uid)
    .order('created_at', ascending: false)
    .limit(100));

Future<void> markAllRead() => _db
    .from('notifications')
    .update({'read_at': DateTime.now().toUtc().toIso8601String()})
    .eq('user_id', _uid)
    .isFilter('read_at', null);

Future<Map<String, dynamic>?> loadFollowSettings(String artistId) => _db
    .from('follows')
    .select('notify_posts, notify_events, events_region_only')
    .eq('follower_id', _uid)
    .eq('artist_id', artistId)
    .maybeSingle();

Future<void> saveFollowSettings(String artistId, Map<String, dynamic> v) =>
    _db.from('follows').update(v).eq('follower_id', _uid).eq('artist_id', artistId);

Future<Map<String, dynamic>?> loadMyHome() =>
    _db.from('profiles').select('region, home_lat, home_lng, home_radius_km').eq('id', _uid).maybeSingle();

Future<void> saveMyHome(Map<String, dynamic> v) => _db.from('profiles').update(v).eq('id', _uid);
