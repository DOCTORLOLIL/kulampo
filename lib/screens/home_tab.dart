import 'package:flutter/material.dart';

import '../data/artists.dart';
import '../data/posts.dart';
import '../l10n/app_localizations.dart';
import '../widgets/artist_widgets.dart';
import '../widgets/post_widgets.dart';

/// Home: two tabs — Feed and My artists.
class HomeTab extends StatelessWidget {
  const HomeTab({super.key, required this.onDiscover});
  final VoidCallback onDiscover;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 2,
      child: Column(children: [
        TabBar(tabs: [Tab(text: t.feed), Tab(text: t.myArtists)]),
        Expanded(
          child: TabBarView(children: [
            PostList(
              loader: loadFeed,
              empty: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(t.noPostsYet),
                const SizedBox(height: 12),
                FilledButton.icon(
                    onPressed: onDiscover, icon: const Icon(Icons.search), label: Text(t.discoverArtists)),
              ]),
            ),
            _MyArtists(onDiscover: onDiscover),
          ]),
        ),
      ]),
    );
  }
}

class _MyArtists extends StatefulWidget {
  const _MyArtists({required this.onDiscover});
  final VoidCallback onDiscover;
  @override
  State<_MyArtists> createState() => _MyArtistsState();
}

class _MyArtistsState extends State<_MyArtists> {
  late Future<List<Map<String, dynamic>>> _list = loadMyArtists();

  Future<void> _refresh() async {
    setState(() => _list = loadMyArtists());
    await _list;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _list,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final list = snap.data ?? [];
        if (list.isEmpty) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(t.noFollowsYet),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: widget.onDiscover,
                icon: const Icon(Icons.search),
                label: Text(t.discoverArtists),
              ),
            ]),
          );
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(children: [
            for (final a in list)
              ArtistTile(artist: a, following: true, onFollowChanged: (_) => _refresh()),
          ]),
        );
      },
    );
  }
}
