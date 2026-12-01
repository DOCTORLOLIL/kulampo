import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../supabase_config.dart';
import '../widgets/get_app.dart';
import '../widgets/legal_links.dart';
import '../widgets/language_picker.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _signUp = false;
  bool _busy = false;

  SupabaseClient get _db => Supabase.instance.client;

  void _msg(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _submitEmail() async {
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      if (_signUp) {
        final res = await _db.auth.signUp(
          email: _email.text.trim(),
          password: _password.text,
          emailRedirectTo: kIsWeb ? null : authRedirect,
        );
        if (res.session == null) _msg(t.checkEmail);
      } else {
        await _db.auth.signInWithPassword(
            email: _email.text.trim(), password: _password.text);
      }
    } on AuthException catch (e) {
      _msg(e.message);
    } catch (_) {
      _msg(t.errorGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _google() async {
    try {
      await _db.auth.signInWithOAuth(OAuthProvider.google, redirectTo: kIsWeb ? null : authRedirect);
    } catch (_) {
      if (mounted) _msg(AppLocalizations.of(context)!.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Align(alignment: AlignmentDirectional.centerEnd, child: LanguagePicker()),
                    const SizedBox(height: 16),
                    Text('Kulampo',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: cs.primary, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(t.welcome,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 32),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                      onPressed: _busy ? null : _google,
                      icon: const Icon(Icons.g_mobiledata, size: 32),
                      label: Text(t.loginGoogle),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Row(children: [
                        const Expanded(child: Divider()),
                        Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(t.or)),
                        const Expanded(child: Divider()),
                      ]),
                    ),
                    TextField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(labelText: t.email, border: const OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _password,
                      obscureText: true,
                      autofillHints: [_signUp ? AutofillHints.newPassword : AutofillHints.password],
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(labelText: t.password, border: const OutlineInputBorder()),
                      onSubmitted: (_) => _submitEmail(),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                      onPressed: _busy ? null : _submitEmail,
                      child: _busy
                          ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text(_signUp ? t.signUp : t.signIn),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                      onPressed: () => setState(() => _signUp = !_signUp),
                      child: Text(_signUp ? t.haveAccount : t.noAccount),
                    ),
                    const AgreeTermsLine(),
                    const SizedBox(height: 16),
                    const Center(child: GetAppCard()),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
