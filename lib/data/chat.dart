import 'package:supabase_flutter/supabase_flutter.dart';

SupabaseClient get _db => Supabase.instance.client;
String get myId => _db.auth.currentUser!.id;

/// True when a database error came from the banned-words filter.
bool isBlockedWord(Object e) => e is PostgrestException && e.message.contains('blocked_word');

// ---------- fans group ----------
Stream<List<Map<String, dynamic>>> groupStream(String artistId) => _db
    .from('group_messages')
    .stream(primaryKey: ['id'])
    .eq('artist_id', artistId)
    .order('created_at', ascending: false)
    .limit(200);

Future<void> sendGroupMessage(String artistId, String body) =>
    _db.from('group_messages').insert({'artist_id': artistId, 'user_id': myId, 'body': body.trim()});

Future<void> deleteGroupMessage(String id) => _db.from('group_messages').delete().eq('id', id);

Future<void> setGroupOpen(String artistId, bool open) =>
    _db.from('artists').update({'group_open': open}).eq('id', artistId);

// ---------- people (names for messages) ----------
final Map<String, Map<String, dynamic>> _people = {};

Future<Map<String, Map<String, dynamic>>> loadPeople(Iterable<String> ids) async {
  final missing = ids.where((i) => !_people.containsKey(i)).toSet().toList();
  if (missing.isNotEmpty) {
    final rows = await _db.from('profiles').select('id, display_name, avatar_url').inFilter('id', missing);
    for (final r in rows) {
      _people[r['id'] as String] = r;
    }
  }
  return _people;
}

// ---------- blocks ----------
Future<Set<String>> loadMyUserBlocks() async {
  final rows = await _db.from('user_blocks').select('blocked_id').eq('blocker_id', myId);
  return {for (final r in rows) r['blocked_id'] as String};
}

Future<void> blockUser(String userId) =>
    _db.from('user_blocks').upsert({'blocker_id': myId, 'blocked_id': userId});

Future<void> artistBlockUser(String artistId, String userId) =>
    _db.from('artist_blocks').upsert({'artist_id': artistId, 'user_id': userId});

Future<bool> amIBlockedBy(String artistId) async {
  final r = await _db.from('artist_blocks').select('user_id').eq('artist_id', artistId).eq('user_id', myId).maybeSingle();
  return r != null;
}

// ---------- private messages ----------
const threadCols = '*, artists(id, name, avatar_url, verified, owner_id), profiles(id, display_name, avatar_url)';

Future<List<Map<String, dynamic>>> loadThreads() async => List<Map<String, dynamic>>.from(
    await _db.from('dm_threads').select(threadCols).order('last_at', ascending: false).limit(100));

/// Finds or opens the fan's thread with an artist.
Future<Map<String, dynamic>> openThread(String artistId) async {
  final found = await _db.from('dm_threads').select(threadCols).eq('artist_id', artistId).eq('user_id', myId).maybeSingle();
  if (found != null) return found;
  return await _db.from('dm_threads').insert({'artist_id': artistId, 'user_id': myId}).select(threadCols).single();
}

Stream<List<Map<String, dynamic>>> dmStream(String threadId) => _db
    .from('dm_messages')
    .stream(primaryKey: ['id'])
    .eq('thread_id', threadId)
    .order('created_at', ascending: false)
    .limit(300);

Future<void> sendDm(String threadId, String body) =>
    _db.from('dm_messages').insert({'thread_id': threadId, 'sender_id': myId, 'body': body.trim()});

Future<void> markThreadRead(String threadId) => _db
    .from('dm_messages')
    .update({'read_at': DateTime.now().toUtc().toIso8601String()})
    .eq('thread_id', threadId)
    .neq('sender_id', myId)
    .isFilter('read_at', null);

Future<void> editGroupMessage(String id, String body) =>
    _db.from('group_messages').update({'body': body}).eq('id', id);
Future<void> editDm(String id, String body) => _db.from('dm_messages').update({'body': body}).eq('id', id);
