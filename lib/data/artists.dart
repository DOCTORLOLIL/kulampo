import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

SupabaseClient get _db => Supabase.instance.client;

/// Category name in the current app language.
String categoryName(BuildContext context, Map<String, dynamic> c) {
  final lang = Localizations.localeOf(context).languageCode;
  return (c['name_$lang'] ?? c['name_en']) as String;
}

Future<List<Map<String, dynamic>>> loadCategories() async =>
    List<Map<String, dynamic>>.from(await _db.from('categories').select().order('sort'));

/// All pages I own (a user may own several).
Future<List<Map<String, dynamic>>> loadMyOwnPages() async => List<Map<String, dynamic>>.from(await _db
    .from('artists')
    .select('*, categories(*)')
    .eq('owner_id', _db.auth.currentUser!.id)
    .order('created_at'));

/// Can I open another page without asking (2 free, more after approval)?
Future<bool> canCreatePage() async => await _db.rpc('can_create_page') as bool;

Future<Map<String, dynamic>?> loadArtist(String id) =>
    _db.from('artists').select('*, categories(*)').eq('id', id).maybeSingle();

/// Uploads an image to artist-media/<uid>/<kind>-<time>.<ext> and returns its public URL.
Future<String> uploadArtistImage(XFile file, String kind) async {
  final uid = _db.auth.currentUser!.id;
  final ext = file.name.split('.').last.toLowerCase();
  final path = '$uid/$kind-${DateTime.now().millisecondsSinceEpoch}.$ext';
  await _db.storage.from('artist-media').uploadBinary(
        path,
        await file.readAsBytes(),
        fileOptions: FileOptions(contentType: ext == 'png' ? 'image/png' : ext == 'webp' ? 'image/webp' : 'image/jpeg'),
      );
  return _db.storage.from('artist-media').getPublicUrl(path);
}

Future<void> saveArtist(Map<String, dynamic> data, {String? id}) async {
  if (id == null) {
    await _db.from('artists').insert({...data, 'owner_id': _db.auth.currentUser!.id});
  } else {
    await _db.from('artists').update(data).eq('id', id);
  }
}

// ---------- follows & discovery ----------

/// Basic columns for artist lists.
const artistListCols = 'id, name, avatar_url, verified, followers_count, category_id, categories(*)';

Future<Set<String>> loadMyFollowIds() async {
  final rows = await _db.from('follows').select('artist_id').eq('follower_id', _db.auth.currentUser!.id);
  return {for (final r in rows) r['artist_id'] as String};
}

Future<void> follow(String artistId) =>
    _db.from('follows').insert({'follower_id': _db.auth.currentUser!.id, 'artist_id': artistId});

Future<void> unfollow(String artistId) => _db
    .from('follows')
    .delete()
    .eq('follower_id', _db.auth.currentUser!.id)
    .eq('artist_id', artistId);

Future<List<Map<String, dynamic>>> loadPopular({int limit = 20}) async => List<Map<String, dynamic>>.from(
    await _db
        .from('artists')
        .select(artistListCols)
        .order('featured', ascending: false)
        .order('followers_count', ascending: false)
        .limit(limit));

Future<List<Map<String, dynamic>>> searchArtists({String query = '', int? categoryId}) async {
  var q = _db.from('artists').select(artistListCols);
  if (query.trim().isNotEmpty) q = q.ilike('name', '%${query.trim()}%');
  if (categoryId != null) q = q.eq('category_id', categoryId);
  return List<Map<String, dynamic>>.from(await q.order('followers_count', ascending: false).limit(50));
}

Future<List<Map<String, dynamic>>> loadMyArtists() async {
  final rows = await _db
      .from('follows')
      .select('artists($artistListCols)')
      .eq('follower_id', _db.auth.currentUser!.id)
      .order('created_at', ascending: false);
  return [for (final r in rows) if (r['artists'] != null) Map<String, dynamic>.from(r['artists'] as Map)];
}
