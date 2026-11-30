import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';

SupabaseClient get _db => Supabase.instance.client;
String? get _uid => _db.auth.currentUser?.id;

const teamRoles = ['manager', 'editor', 'events', 'moderator'];

String roleName(AppLocalizations t, String r) => switch (r) {
      'owner' => t.roleOwner,
      'manager' => t.roleManager,
      'editor' => t.roleEditor,
      'events' => t.roleEvents,
      _ => t.roleModerator,
    };

/// My team roles, by artist id. Loaded at sign-in and after accepting an invite.
Map<String, String> myTeamRoles = {};

Future<void> refreshMyTeamRoles() async {
  if (_uid == null) return;
  final rows = await _db.from('team_members').select('artist_id, role').eq('user_id', _uid!);
  myTeamRoles = {for (final r in rows) r['artist_id'] as String: r['role'] as String};
}

/// Same rules as has_artist_perm() in the database.
bool can(Map<String, dynamic> artist, String perm) {
  if (artist['owner_id'] != null && artist['owner_id'] == _uid) return true;
  final role = myTeamRoles[artist['id']];
  if (role == null) return false;
  return switch (perm) {
    'posts' => role == 'manager' || role == 'editor',
    'events' => role == 'manager' || role == 'events',
    'moderate' || 'dms' => role == 'manager' || role == 'moderator',
    'page' => role == 'manager',
    _ => false,
  };
}

Future<List<Map<String, dynamic>>> loadTeam(String artistId) async => List<Map<String, dynamic>>.from(await _db
    .from('team_members')
    .select('*, profiles(display_name, avatar_url)')
    .eq('artist_id', artistId)
    .order('created_at'));

Future<List<Map<String, dynamic>>> loadTeamInvites(String artistId) async =>
    List<Map<String, dynamic>>.from(await _db.from('team_invites').select().eq('artist_id', artistId).order('created_at'));

Future<void> inviteMember(String artistId, String email, String role) =>
    _db.from('team_invites').insert({'artist_id': artistId, 'email': email.trim().toLowerCase(), 'role': role});

Future<void> cancelInvite(String id) => _db.from('team_invites').delete().eq('id', id);

Future<void> removeMember(String artistId, String userId) =>
    _db.from('team_members').delete().eq('artist_id', artistId).eq('user_id', userId);

Future<void> changeMemberRole(String artistId, String userId, String role) =>
    _db.from('team_members').update({'role': role}).eq('artist_id', artistId).eq('user_id', userId);

/// Invites sent to my email (RLS matches the email of the signed-in user).
Future<List<Map<String, dynamic>>> loadMyInvites() async {
  final email = _db.auth.currentUser?.email;
  if (email == null) return [];
  return List<Map<String, dynamic>>.from(
      await _db.from('team_invites').select('*, artists(id, name, avatar_url)').eq('email', email.toLowerCase()));
}

Future<void> acceptInvite(String id) async {
  await _db.rpc('accept_team_invite', params: {'invite_id': id});
  await refreshMyTeamRoles();
}

/// Artists I'm on the team of (not owner).
Future<List<Map<String, dynamic>>> loadMyTeamArtists() async {
  if (_uid == null) return [];
  final rows = await _db
      .from('team_members')
      .select('role, artists(id, name, avatar_url, verified, owner_id, followers_count, category_id, categories(*))')
      .eq('user_id', _uid!);
  return [
    for (final r in rows)
      if (r['artists'] != null) {...Map<String, dynamic>.from(r['artists'] as Map), '_role': r['role']},
  ];
}

// ---------- blue check ----------
Future<Map<String, dynamic>?> loadLastVerification(String artistId) => _db
    .from('verification_requests')
    .select()
    .eq('artist_id', artistId)
    .order('created_at', ascending: false)
    .limit(1)
    .maybeSingle();

Future<void> requestVerification(String artistId, String proofUrl, String note) =>
    _db.from('verification_requests').insert({
      'artist_id': artistId,
      'requested_by': _uid,
      'proof_url': proofUrl.trim(),
      'note': note.trim().isEmpty ? null : note.trim(),
    });
