import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app_state.dart';
import '../data/team.dart';
import '../push.dart';
import 'artist_shell.dart';
import 'home_shell.dart';
import 'login_screen.dart';
import 'pick_artists_screen.dart';
import 'role_screen.dart';

/// Decides which screen to show: login → choose role → app.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});
  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _db = Supabase.instance.client;
  Future<Map<String, dynamic>?>? _profile;
  String? _userId;

  Future<Map<String, dynamic>?> _load(String id) async {
    final p = await _db
        .from('profiles')
        .select('id, display_name, avatar_url, role, language, region, onboarded, is_admin, phone_check')
        .eq('id', id)
        .maybeSingle();
    if (p != null) p['phone'] = await _db.rpc('my_phone');
    initPush(); // phone only; asks permission once
    try {
      await refreshMyTeamRoles();
    } catch (_) {}
    final lang = p?['language'] as String?;
    if (lang != null) appLocale.value = Locale(lang);
    return p;
  }

  void _reload() => setState(() => _profile = _load(_userId!));

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _db.auth.onAuthStateChange,
      builder: (context, _) {
        final user = _db.auth.currentUser;
        if (user == null) {
          _userId = null;
          _profile = null;
          return const LoginScreen();
        }
        if (_userId != user.id) {
          _userId = user.id;
          _profile = _load(user.id);
        }
        return FutureBuilder<Map<String, dynamic>?>(
          future: _profile,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            final role = snap.data?['role'] as String?;
            if (role == null || snap.data?['phone'] == null) {
              return RoleScreen(onDone: _reload, hasPhone: snap.data?['phone'] != null);
            }
            if (snap.data?['onboarded'] != true) return PickArtistsScreen(onDone: _reload);
            final hasArtistAccess = role == 'artist' || myTeamRoles.isNotEmpty;
            return ValueListenableBuilder<bool>(
              valueListenable: artistMode,
              builder: (context, artist, _) => hasArtistAccess && artist
                  ? ArtistShell(profile: snap.data!, onProfileChanged: _reload)
                  : HomeShell(profile: snap.data!, onProfileChanged: _reload, canSwitchToArtist: hasArtistAccess),
            );
          },
        );
      },
    );
  }
}
