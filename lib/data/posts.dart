import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'artists.dart';

SupabaseClient get _db => Supabase.instance.client;
String get _uid => _db.auth.currentUser!.id;

const postCols = '*, artists(id, name, avatar_url, verified, owner_id)';

/// Extracts the 11-char video id from any YouTube link (watch, youtu.be, shorts, embed).
String? youtubeIdFromUrl(String url) {
  final m = RegExp(r'(?:v=|youtu\.be/|shorts/|embed/|live/)([A-Za-z0-9_-]{11})').firstMatch(url);
  return m?.group(1);
}

Future<List<Map<String, dynamic>>> loadFeed() async {
  final ids = await loadMyFollowIds();
  if (ids.isEmpty) return [];
  return List<Map<String, dynamic>>.from(await _db
      .from('posts')
      .select(postCols)
      .inFilter('artist_id', ids.toList())
      .lte('publish_at', DateTime.now().toUtc().toIso8601String())
      .order('publish_at', ascending: false)
      .limit(50));
}

/// Posts of one artist. The owner also sees scheduled posts (RLS allows it).
Future<List<Map<String, dynamic>>> loadArtistPosts(String artistId) async =>
    List<Map<String, dynamic>>.from(await _db
        .from('posts')
        .select(postCols)
        .eq('artist_id', artistId)
        .order('publish_at', ascending: false)
        .limit(50));

Future<Set<String>> loadMyLikes(Iterable<String> postIds) async {
  if (postIds.isEmpty) return {};
  final rows = await _db.from('likes').select('post_id').eq('user_id', _uid).inFilter('post_id', postIds.toList());
  return {for (final r in rows) r['post_id'] as String};
}

Future<void> setLike(String postId, bool liked) => liked
    ? _db.from('likes').insert({'user_id': _uid, 'post_id': postId})
    : _db.from('likes').delete().eq('user_id', _uid).eq('post_id', postId);

Future<String> uploadPostImage(XFile f) async {
  final ext = f.name.split('.').last.toLowerCase();
  final path = '$_uid/${DateTime.now().microsecondsSinceEpoch}.$ext';
  await _db.storage.from('post-media').uploadBinary(path, await f.readAsBytes(),
      fileOptions: FileOptions(contentType: ext == 'png' ? 'image/png' : ext == 'webp' ? 'image/webp' : 'image/jpeg'));
  return _db.storage.from('post-media').getPublicUrl(path);
}

Future<void> createPost({
  required String artistId,
  String? body,
  List<String> images = const [],
  String? youtubeId,
  String? linkUrl,
  DateTime? publishAt,
}) =>
    _db.from('posts').insert({
      'artist_id': artistId,
      'author_id': _uid,
      'body': (body ?? '').trim().isEmpty ? null : body!.trim(),
      'images': images,
      'youtube_id': youtubeId,
      'link_url': (linkUrl ?? '').trim().isEmpty ? null : linkUrl!.trim(),
      if (publishAt != null) 'publish_at': publishAt.toUtc().toIso8601String(),
    });

Future<void> deletePost(String id) => _db.from('posts').delete().eq('id', id);

Future<List<Map<String, dynamic>>> loadComments(String postId) async => List<Map<String, dynamic>>.from(
    await _db.from('comments').select('*, profiles(display_name, avatar_url)').eq('post_id', postId).order('created_at'));

Future<void> addComment(String postId, String body) =>
    _db.from('comments').insert({'post_id': postId, 'user_id': _uid, 'body': body.trim()});

Future<void> deleteComment(String id) => _db.from('comments').delete().eq('id', id);

Future<void> sendReport(String type, String id, String reason) =>
    _db.from('reports').insert({'reporter_id': _uid, 'target_type': type, 'target_id': id, 'reason': reason});

Future<void> editPostText(String id, String body) => _db.from('posts').update({'body': body}).eq('id', id);
Future<void> editComment(String id, String body) => _db.from('comments').update({'body': body}).eq('id', id);
