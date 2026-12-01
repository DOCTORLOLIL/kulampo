import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';

/// SMS code verification of the phone saved at sign-up (needs an SMS provider in Supabase).
class PhoneVerifyScreen extends StatefulWidget {
  const PhoneVerifyScreen({super.key});
  @override
  State<PhoneVerifyScreen> createState() => _PhoneVerifyScreenState();
}

class _PhoneVerifyScreenState extends State<PhoneVerifyScreen> {
  final _code = TextEditingController();
  String? _phone;
  bool _sent = false, _busy = false;
  SupabaseClient get _db => Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    _db.rpc('my_phone').then((p) => mounted ? setState(() => _phone = p as String?) : null);
  }

  void _snack(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _send() async {
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await _db.auth.updateUser(UserAttributes(phone: _phone));
      setState(() => _sent = true);
    } catch (_) {
      _snack(t.smsNotReady);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verify() async {
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await _db.auth.verifyOTP(type: OtpType.phoneChange, phone: _phone!, token: _code.text.trim());
      if (!mounted) return;
      _snack(t.phoneVerified);
      Navigator.pop(context, true);
    } catch (_) {
      _snack(t.codeWrong);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.verifyPhone)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(_phone ?? '…', textDirection: TextDirection.ltr, textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 24),
        if (!_sent)
          FilledButton.icon(
            onPressed: _busy || _phone == null ? null : _send,
            icon: const Icon(Icons.sms_outlined),
            label: Text(t.sendCode),
          )
        else ...[
          TextField(
            controller: _code,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.oneTimeCode],
            decoration: InputDecoration(labelText: t.enterCode),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _busy ? null : _verify, child: Text(t.verifyPhone)),
        ],
      ]),
    );
  }
}
