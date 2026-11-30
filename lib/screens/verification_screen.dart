import 'package:flutter/material.dart';

import '../data/team.dart';
import '../l10n/app_localizations.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key, required this.artistId});
  final String artistId;
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  late Future<Map<String, dynamic>?> _last = loadLastVerification(widget.artistId);
  final _proof = TextEditingController();
  final _note = TextEditingController();
  bool _busy = false;

  Future<void> _send() async {
    final t = AppLocalizations.of(context)!;
    if (_proof.text.trim().length < 5) return;
    setState(() => _busy = true);
    try {
      await requestVerification(widget.artistId, _proof.text, _note.text);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.requestSent)));
      setState(() => _last = loadLastVerification(widget.artistId));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.errorGeneric)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.requestVerification)),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _last,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          final last = snap.data;
          if (last?['status'] == 'approved') {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.verified, size: 64, color: Colors.blue.shade600),
                const SizedBox(height: 8),
                Text(t.verified, style: Theme.of(context).textTheme.titleLarge),
              ]),
            );
          }
          if (last?['status'] == 'open') {
            return Center(child: Text(t.requestPending, style: Theme.of(context).textTheme.titleMedium));
          }
          return ListView(padding: const EdgeInsets.all(16), children: [
            if (last?['status'] == 'rejected')
              Card(child: ListTile(leading: const Icon(Icons.info_outline), title: Text(t.requestRejected))),
            const SizedBox(height: 8),
            TextField(
              controller: _proof,
              keyboardType: TextInputType.url,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                  labelText: t.proofUrl, helperText: t.proofHint, helperMaxLines: 3, border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _note,
              maxLength: 500,
              maxLines: 3,
              decoration: InputDecoration(labelText: t.notes, border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _busy ? null : _send,
              child: Text(t.requestVerification),
            ),
          ]);
        },
      ),
    );
  }
}
