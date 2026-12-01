import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../widgets/phone_field.dart';

class RoleScreen extends StatefulWidget {
  const RoleScreen({super.key, required this.onDone, this.hasPhone = false});
  final VoidCallback onDone;
  final bool hasPhone;
  @override
  State<RoleScreen> createState() => _RoleScreenState();
}

class _RoleScreenState extends State<RoleScreen> {
  bool _busy = false;
  String _code = '+972';
  final _number = TextEditingController();

  Future<void> _choose(String role) async {
    final t = AppLocalizations.of(context)!;
    String? phone;
    if (!widget.hasPhone) {
      phone = toE164(_code, _number.text);
      if (phone == null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.phoneInvalid)));
        return;
      }
    }
    setState(() => _busy = true);
    final db = Supabase.instance.client;
    try {
      await db.from('profiles').update({'role': role, 'phone': ?phone}).eq('id', db.auth.currentUser!.id);
      widget.onDone();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.errorGeneric)));
    }
  }

  Widget _card(IconData icon, String title, String desc, String role) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _busy ? null : () => _choose(role),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(children: [
            Icon(icon, size: 40, color: cs.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(desc),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.chooseRole,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 24),
                if (!widget.hasPhone) ...[
                  PhoneField(code: _code, number: _number, onCodeChanged: (c) => setState(() => _code = c)),
                  const SizedBox(height: 16),
                ],
                _card(Icons.favorite, t.iAmFan, t.fanDesc, 'fan'),
                const SizedBox(height: 12),
                _card(Icons.mic, t.iAmArtist, t.artistDesc, 'artist'),
                if (_busy) const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator())),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
