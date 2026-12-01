import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_state.dart';
import 'screens/notifications_screen.dart';

bool _started = false;

/// Push notifications (phone only). Asks permission once, saves this device's token.
Future<void> initPush() async {
  if (kIsWeb || _started) return;
  _started = true;
  try {
    await Firebase.initializeApp();
    final fm = FirebaseMessaging.instance;
    final perm = await fm.requestPermission();
    if (perm.authorizationStatus == AuthorizationStatus.denied) return;
    final token = await fm.getToken();
    if (token != null) await _save(token);
    fm.onTokenRefresh.listen(_save);

    // App open: show a small banner (the system doesn't show it in the foreground).
    FirebaseMessaging.onMessage.listen((m) {
      final ctx = navigatorKey.currentContext;
      final n = m.notification;
      if (ctx == null || n == null) return;
      ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
        content: Text([n.title, n.body].whereType<String>().join(' · ')),
        action: SnackBarAction(label: '›', onPressed: _openNotifications),
      ));
    });
    // Tap on a push: open the notifications screen.
    FirebaseMessaging.onMessageOpenedApp.listen((_) => _openNotifications());
    final first = await fm.getInitialMessage();
    if (first != null) _openNotifications();
  } catch (e) {
    debugPrint('push init failed: $e');
  }
}

void _openNotifications() =>
    navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const NotificationsScreen()));

Future<void> _save(String token) async {
  final db = Supabase.instance.client;
  final uid = db.auth.currentUser?.id;
  if (uid == null) return;
  await db.from('push_tokens').upsert({
    'token': token,
    'user_id': uid,
    'platform': defaultTargetPlatform.name,
    'updated_at': DateTime.now().toUtc().toIso8601String(),
  });
}

/// Call before sign-out so this phone stops getting the old user's pushes.
Future<void> removePushToken() async {
  if (kIsWeb || !_started) return;
  try {
    final t = await FirebaseMessaging.instance.getToken();
    if (t != null) await Supabase.instance.client.from('push_tokens').delete().eq('token', t);
  } catch (_) {}
  _started = false;
}
