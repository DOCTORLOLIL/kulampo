import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app_state.dart';
import '../data/artists.dart';
import '../data/events.dart';
import '../data/posts.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import '../theme.dart';
import '../widgets/fan_group.dart';
import '../widgets/get_app.dart';
import '../widgets/post_widgets.dart';
import 'artist_edit_screen.dart';
import 'artist_page_screen.dart';
import 'inbox_screen.dart';
import 'post_composer_screen.dart';
import 'profile_screen.dart';
import 'team_screen.dart';
import 'verification_screen.dart';

/// Artist menu: My page · Posts · Events · Fans · Manage.
class ArtistShell extends StatefulWidget {
  const ArtistShell({super.key, required this.profile, required this.onProfileChanged});
  final Map<String, dynamic> profile;
  final VoidCallback onProfileChanged;
  @override
  State<ArtistShell> createState() => _ArtistShellState();
}

class _ArtistShellState extends State<ArtistShell> {
  int _tab = 0;
  List<Map<String, dynamic>> _pages = [];
  Map<String, dynamic>? _artist;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// My own page (if any) + pages I'm on the team of.
  Future<void> _load() async {
    setState(() => _loading = true);
    final own = await loadMyArtist();
    final team = await loadMyTeamArtists();
    _pages = [if (own != null) own, ...team];
    final keep = _pages.where((p) => p['id'] == currentArtistId.value).firstOrNull;
    final pick = keep ?? (_pages.isNotEmpty ? _pages.first : null);
    currentArtistId.value = pick?['id'] as String?;
    _artist = pick == null ? null : await loadArtist(pick['id'] as String);
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _switchPage(String id) async {
    currentArtistId.value = id;
    final a = await loadArtist(id);
    if (mounted) setState(() => _artist = a);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final a = _artist;
    final titles = [t.myPage, t.myPosts, t.navEvents, t.fans, t.manage];

    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (a == null) {
      body = _CreatePagePrompt(onCreated: _load);
    } else {
      final id = a['id'] as String;
      body = switch (_tab) {
        0 => ArtistPageScreen(key: ValueKey('page$id'), artistId: id, embedded: true),
        1 => _PostsTab(key: ValueKey('posts$id'), artist: a),
        2 => ArtistEventsList(key: ValueKey('ev$id'), artistId: id, isOwner: can(a, 'events')),
        3 => _FansTab(key: ValueKey('fans$id'), artist: a),
        _ => _ManageTab(
            key: ValueKey('m$id'),
            artist: a,
            profile: widget.profile,
            onProfileChanged: widget.onProfileChanged,
            onArtistChanged: () => _switchPage(id),
          ),
      };
    }

    return Scaffold(
      appBar: AppBar(
        title: _pages.length > 1 && a != null
            ? PopupMenuButton<String>(
                tooltip: t.choosePage,
                onSelected: _switchPage,
                itemBuilder: (_) => [
                  for (final p in _pages)
                    CheckedPopupMenuItem(value: p['id'] as String, checked: p['id'] == a['id'], child: Text(p['name'] as String)),
                ],
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Flexible(child: Text(a['name'] as String, overflow: TextOverflow.ellipsis)),
                  const Icon(Icons.arrow_drop_down),
                ]),
              )
            : Text(a?['name'] as String? ?? titles[_tab]),
        actions: [
          const GetAppButton(),
          TextButton.icon(
            onPressed: () => artistMode.value = false,
            icon: const Icon(Icons.swap_horiz),
            label: Text(t.fanMode),
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: a == null
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: [
                NavigationDestination(icon: const Icon(Icons.star_outline), selectedIcon: const Icon(Icons.star), label: t.myPage),
                NavigationDestination(icon: const Icon(Icons.article_outlined), selectedIcon: const Icon(Icons.article), label: t.myPosts),
                NavigationDestination(icon: const Icon(Icons.event_outlined), selectedIcon: const Icon(Icons.event), label: t.navEvents),
                NavigationDestination(icon: const Icon(Icons.groups_outlined), selectedIcon: const Icon(Icons.groups), label: t.fans),
                NavigationDestination(icon: const Icon(Icons.dashboard_outlined), selectedIcon: const Icon(Icons.dashboard), label: t.manage),
              ],
            ),
    );
  }
}

class _CreatePagePrompt extends StatelessWidget {
  const _CreatePagePrompt({required this.onCreated});
  final VoidCallback onCreated;
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return ListView(children: [
      GradientHeader(
        child: Column(children: [
          const Icon(Icons.mic, size: 56),
          const SizedBox(height: 12),
          Text(t.createPagePrompt, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: () async {
              final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => const ArtistEditScreen()));
              if (ok == true) onCreated();
            },
            icon: const Icon(Icons.add),
            label: Text(t.createPage),
          ),
        ]),
      ),
      const Center(child: GetAppCard()),
    ]);
  }
}

class _PostsTab extends StatefulWidget {
  const _PostsTab({super.key, required this.artist});
  final Map<String, dynamic> artist;
  @override
  State<_PostsTab> createState() => _PostsTabState();
}

class _PostsTabState extends State<_PostsTab> {
  final _list = GlobalKey<PostListState>();
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final id = widget.artist['id'] as String;
    return Column(children: [
      if (can(widget.artist, 'posts'))
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: () async {
              final ok = await Navigator.push<bool>(
                  context, MaterialPageRoute(builder: (_) => PostComposerScreen(artistId: id)));
              if (ok == true) _list.currentState?.reload();
            },
            icon: const Icon(Icons.edit_note),
            label: Text(t.writeNewPost),
          ),
        ),
      Expanded(child: PostList(key: _list, loader: () => loadArtistPosts(id))),
    ]);
  }
}

class _FansTab extends StatelessWidget {
  const _FansTab({super.key, required this.artist});
  final Map<String, dynamic> artist;
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 2,
      child: Column(children: [
        TabBar(tabs: [Tab(text: t.fansGroup), Tab(text: t.navMessages)]),
        Expanded(
          child: TabBarView(children: [
            FanGroup(artist: artist, isOwner: can(artist, 'moderate')),
            can(artist, 'dms') ? const InboxScreen() : Center(child: Text(t.dmsClosed)),
          ]),
        ),
      ]),
    );
  }
}

class _ManageTab extends StatefulWidget {
  const _ManageTab({
    super.key,
    required this.artist,
    required this.profile,
    required this.onProfileChanged,
    required this.onArtistChanged,
  });
  final Map<String, dynamic> artist, profile;
  final VoidCallback onProfileChanged, onArtistChanged;
  @override
  State<_ManageTab> createState() => _ManageTabState();
}

class _ManageTabState extends State<_ManageTab> {
  Map<String, dynamic> get a => widget.artist;
  late Future<(int, Map<String, dynamic>?)> _stats = _loadStats();
  late bool _group = a['group_open'] != false, _dms = a['dms_open'] == true;

  Future<(int, Map<String, dynamic>?)> _loadStats() async {
    final db = Supabase.instance.client;
    final posts = await db.from('posts').select('likes_count').eq('artist_id', a['id']);
    final likes = posts.fold<int>(0, (s, p) => s + (p['likes_count'] as int? ?? 0));
    final events = await loadArtistEvents(a['id'] as String);
    return (likes, events.isEmpty ? null : events.first);
  }

  Future<void> _setFlag(String key, bool v) async {
    await Supabase.instance.client.from('artists').update({key: v}).eq('id', a['id']);
    widget.onArtistChanged();
  }

  Widget _stat(String label, String value, IconData icon) => Expanded(
        child: Column(children: [
          Icon(icon),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          Text(label),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).toLanguageTag();
    final isOwner = a['owner_id'] == Supabase.instance.client.auth.currentUser?.id;
    final followers = a['followers_count'] as int? ?? 0;
    return RefreshIndicator(
      onRefresh: () async => setState(() => _stats = _loadStats()),
      child: ListView(padding: const EdgeInsets.only(bottom: 24), children: [
        FutureBuilder<(int, Map<String, dynamic>?)>(
          future: _stats,
          builder: (context, snap) {
            final likes = snap.data?.$1;
            final next = snap.data?.$2;
            return GradientHeader(
              child: Column(children: [
                Row(children: [
                  _stat(t.followersLabel, '$followers', Icons.people_alt_outlined),
                  _stat(t.totalLikes, likes == null ? '…' : '$likes', Icons.favorite_border),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  const Icon(Icons.event),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(next == null
                        ? '${t.nextEvent}: —'
                        : '${t.nextEvent}: ${next['title']} · ${DateFormat.MMMd(lang).add_Hm().format(DateTime.parse(next['starts_at']).toLocal())}'),
                  ),
                ]),
              ]),
            );
          },
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.rocket_launch_outlined),
            title: Text(t.promoTools),
            subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.promoLocked(followers)),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: (followers / 1000).clamp(0, 1).toDouble(), borderRadius: BorderRadius.circular(8)),
            ]),
            trailing: followers >= 1000 ? Text(t.comingSoon) : const Icon(Icons.lock_outline),
          ),
        ),
        Card(
          child: Column(children: [
            if (can(a, 'page'))
              ListTile(
                leading: const Icon(Icons.edit),
                title: Text(t.editPage),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => ArtistEditScreen(artist: a)));
                  if (ok == true) widget.onArtistChanged();
                },
              ),
            if (can(a, 'page')) ...[
              SwitchListTile(
                secondary: const Icon(Icons.forum_outlined),
                title: Text(t.groupOpen),
                value: _group,
                onChanged: (v) {
                  setState(() => _group = v);
                  _setFlag('group_open', v);
                },
              ),
              SwitchListTile(
                secondary: const Icon(Icons.mail_outline),
                title: Text(t.dmsOpen),
                value: _dms,
                onChanged: (v) {
                  setState(() => _dms = v);
                  _setFlag('dms_open', v);
                },
              ),
            ],
            if (isOwner)
              ListTile(
                leading: const Icon(Icons.groups_2_outlined),
                title: Text(t.team),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TeamScreen(artistId: a['id'] as String))),
              ),
            if (isOwner && a['verified'] != true)
              ListTile(
                leading: Icon(Icons.verified_outlined, color: Colors.blue.shade600),
                title: Text(t.requestVerification),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => VerificationScreen(artistId: a['id'] as String))),
              ),
          ]),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(t.personalSettings),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Scaffold(
                  appBar: AppBar(title: Text(t.personalSettings)),
                  body: ProfileScreen(profile: widget.profile, onChanged: widget.onProfileChanged),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
