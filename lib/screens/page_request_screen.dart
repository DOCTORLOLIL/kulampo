import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/artists.dart';
import '../l10n/app_localizations.dart';

/// Request for a 3rd (4th, 5th…) artist page. Existing pages are attached automatically.
class PageRequestScreen extends StatefulWidget {
  const PageRequestScreen({super.key});
  @override
  State<PageRequestScreen> createState() => _PageRequestScreenState();
}

class _PageRequestScreenState extends State<PageRequestScreen> {
  SupabaseClient get _db => Supabase.instance.client;
  late Future<(Map<String, dynamic>?, List<Map<String, dynamic>>)> _data = _load();
  final _name = TextEditingController();
  final _reason = TextEditingController();
  final _answer = TextEditingController();
  bool _busy = false;

  Future<(Map<String, dynamic>?, List<Map<String, dynamic>>)> _load() async {
    final last = await _db
        .from('page_requests')
        .select()
        .eq('user_id', _db.auth.currentUser!.id)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return (last, await loadMyOwnPages());
  }

  void _snack(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _run(Future<void> Function() f) async {
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await f();
      _snack(t.requestSent);
      setState(() => _data = _load());
    } catch (_) {
      _snack(t.errorGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.pageRequest)),
      body: FutureBuilder<(Map<String, dynamic>?, List<Map<String, dynamic>>)>(
        future: _data,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final (last, pages) = snap.data!;
          final status = last?['status'] as String?;
          final pagesCard = Card(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ListTile(title: Text(t.existingPages, style: Theme.of(context).textTheme.titleMedium)),
              for (final p in pages)
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: p['avatar_url'] != null ? NetworkImage(p['avatar_url'] as String) : null,
                    child: p['avatar_url'] == null ? const Icon(Icons.person) : null,
                  ),
                  title: Text(p['name'] as String),
                ),
            ]),
          );

          if (status == 'open') {
            return ListView(padding: const EdgeInsets.all(12), children: [
              Card(child: ListTile(leading: const Icon(Icons.hourglass_top), title: Text(t.requestPending),
                  subtitle: Text(last!['requested_name'] as String))),
              pagesCard,
            ]);
          }
          if (status == 'needs_info') {
            return ListView(padding: const EdgeInsets.all(12), children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: Text(t.adminAsks),
                  subtitle: Text(last!['admin_question'] as String? ?? ''),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(4),
                child: TextField(controller: _answer, maxLength: 1500, minLines: 3, maxLines: 8,
                    decoration: InputDecoration(labelText: t.yourAnswer)),
              ),
              FilledButton(
                onPressed: _busy
                    ? null
                    : () {
                        if (_answer.text.trim().length < 10) return _snack(t.reasonTooShort);
                        _run(() => _db.rpc('answer_page_request', params: {'req': last!['id'], 'answer': _answer.text.trim()}));
                      },
                child: Text(t.sendAnswer),
              ),
            ]);
          }
          return ListView(padding: const EdgeInsets.all(12), children: [
            if (status == 'rejected')
              Card(child: ListTile(leading: const Icon(Icons.info_outline), title: Text(t.requestDeclined),
                  subtitle: last?['admin_note'] != null ? Text(last!['admin_note'] as String) : null)),
            Padding(padding: const EdgeInsets.all(8), child: Text(t.pageRequestIntro)),
            pagesCard,
            const SizedBox(height: 8),
            TextField(controller: _name, maxLength: 80, decoration: InputDecoration(labelText: t.requestedName)),
            TextField(controller: _reason, maxLength: 1500, minLines: 4, maxLines: 8,
                decoration: InputDecoration(labelText: t.reasonLabel)),
            const SizedBox(height: 8),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _busy
                  ? null
                  : () {
                      if (_name.text.trim().isEmpty) return _snack(t.nameRequired);
                      if (_reason.text.trim().length < 10) return _snack(t.reasonTooShort);
                      _run(() => _db.rpc('request_extra_page', params: {'name': _name.text.trim(), 'why': _reason.text.trim()}));
                    },
              child: Text(t.sendRequest),
            ),
          ]);
        },
      ),
    );
  }
}
