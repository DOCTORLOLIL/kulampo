import 'dart:async';

import 'package:flutter/material.dart';

import '../data/artists.dart';
import '../l10n/app_localizations.dart';
import '../widgets/artist_widgets.dart';

/// Search by name, filter by category, popular row.
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _search = TextEditingController();
  Timer? _debounce;
  List<Map<String, dynamic>> _categories = [], _popular = [], _results = [];
  Set<String> _following = {};
  int? _categoryId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final r = await Future.wait([loadCategories(), loadPopular(limit: 15), loadMyFollowIds()]);
    if (!mounted) return;
    _categories = r[0] as List<Map<String, dynamic>>;
    _popular = r[1] as List<Map<String, dynamic>>;
    _following = r[2] as Set<String>;
    await _run();
  }

  Future<void> _run() async {
    setState(() => _loading = true);
    final res = await searchArtists(query: _search.text, categoryId: _categoryId);
    if (mounted) setState(() {
      _results = res;
      _loading = false;
    });
  }

  void _onType(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _run);
  }

  void _onFollow(String id, bool v) => setState(() => v ? _following.add(id) : _following.remove(id));

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final showPopular = _search.text.isEmpty && _categoryId == null && _popular.isNotEmpty;
    return RefreshIndicator(
      onRefresh: _init,
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: SearchBar(
              controller: _search,
              hintText: t.search,
              leading: const Icon(Icons.search),
              onChanged: _onType,
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(t.all),
                    selected: _categoryId == null,
                    onSelected: (_) {
                      _categoryId = null;
                      _run();
                    },
                  ),
                ),
                for (final c in _categories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(categoryName(context, c)),
                      selected: _categoryId == c['id'],
                      onSelected: (_) {
                        _categoryId = c['id'] as int;
                        _run();
                      },
                    ),
                  ),
              ],
            ),
          ),
          if (showPopular) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(t.popular, style: Theme.of(context).textTheme.titleMedium),
            ),
            SizedBox(
              height: 128,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [for (final a in _popular) ArtistCircle(artist: a)],
              ),
            ),
            const Divider(),
          ],
          if (_loading)
            const Padding(padding: EdgeInsets.all(32), child: Center(child: CircularProgressIndicator()))
          else if (_results.isEmpty)
            Padding(padding: const EdgeInsets.all(32), child: Center(child: Text(t.noResults)))
          else
            for (final a in _results)
              ArtistTile(
                artist: a,
                following: _following.contains(a['id']),
                onFollowChanged: (v) => _onFollow(a['id'] as String, v),
              ),
        ],
      ),
    );
  }
}
