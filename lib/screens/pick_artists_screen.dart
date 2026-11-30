import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/artists.dart';
import '../l10n/app_localizations.dart';
import '../widgets/artist_widgets.dart';

/// After sign-up: choose first artists to follow (can skip).
class PickArtistsScreen extends StatefulWidget {
  const PickArtistsScreen({super.key, required this.onDone});
  final VoidCallback onDone;
  @override
  State<PickArtistsScreen> createState() => _PickArtistsScreenState();
}

class _PickArtistsScreenState extends State<PickArtistsScreen> {
  List<Map<String, dynamic>> _artists = [];
  final Set<String> _picked = {};
  bool _loading = true, _busy = false;

  @override
  void initState() {
    super.initState();
    loadPopular(limit: 30).then((a) => mounted ? setState(() {
          _artists = a;
          _loading = false;
        }) : null);
  }

  Future<void> _finish() async {
    setState(() => _busy = true);
    final db = Supabase.instance.client;
    try {
      for (final id in _picked) {
        await follow(id);
      }
      await db.from('profiles').update({'onboarded': true}).eq('id', db.auth.currentUser!.id);
      widget.onDone();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.errorGeneric)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        actions: [TextButton(onPressed: _busy ? null : _finish, child: Text(t.skip))],
      ),
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(children: [
              Text(t.pickFirstArtists,
                  textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(t.pickFirstArtistsSub, textAlign: TextAlign.center),
            ]),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _artists.isEmpty
                    ? Center(child: Text(t.noResults))
                    : GridView.extent(
                        maxCrossAxisExtent: 110,
                        childAspectRatio: 0.72,
                        padding: const EdgeInsets.all(12),
                        children: [
                          for (final a in _artists)
                            ArtistCircle(
                              artist: a,
                              selected: _picked.contains(a['id']),
                              onTap: () => setState(() {
                                final id = a['id'] as String;
                                _picked.contains(id) ? _picked.remove(id) : _picked.add(id);
                              }),
                            ),
                        ],
                      ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _busy ? null : _finish,
              child: _busy
                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(t.continueBtn),
            ),
          ),
        ]),
      ),
    );
  }
}
