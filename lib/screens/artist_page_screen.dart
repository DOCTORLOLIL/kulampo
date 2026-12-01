import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/artists.dart';
import '../data/chat.dart';
import '../data/events.dart';
import '../data/posts.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import '../widgets/artist_widgets.dart';
import '../widgets/event_widgets.dart';
import '../widgets/fan_group.dart';
import '../widgets/notif_settings.dart';
import '../widgets/post_widgets.dart';
import 'artist_edit_screen.dart';
import 'dm_thread_screen.dart';
import 'event_edit_screen.dart';
import 'post_composer_screen.dart';
import 'team_screen.dart';
import 'verification_screen.dart';

/// Public artist page: cover, avatar, name, category, bio, links, tabs.
class ArtistPageScreen extends StatefulWidget {
  const ArtistPageScreen({super.key, required this.artistId, this.embedded = false});
  final String artistId;

  /// Inside the artist menu: no app bar / FAB (the shell has its own).
  final bool embedded;
  @override
  State<ArtistPageScreen> createState() => _ArtistPageScreenState();
}

class _ArtistPageScreenState extends State<ArtistPageScreen> {
  late Future<Map<String, dynamic>?> _artist = loadArtist(widget.artistId);
  late final Future<Set<String>> _myFollows = loadMyFollowIds();
  int? _count;
  bool? _following;
  final _postsKey = GlobalKey<PostListState>();

  static const _icons = {
    'instagram': Icons.camera_alt_outlined,
    'facebook': Icons.facebook,
    'tiktok': Icons.music_note,
    'youtube': Icons.play_circle_outline,
    'website': Icons.public,
  };

  Future<void> _open(String url) async {
    final u = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
    if (u != null) await launchUrl(u, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return FutureBuilder<Map<String, dynamic>?>(
      future: _artist,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final a = snap.data;
        if (a == null) return Scaffold(appBar: AppBar(), body: Center(child: Text(t.errorGeneric)));
        final isOwner = a['owner_id'] == Supabase.instance.client.auth.currentUser?.id;
        final isTeam = isOwner || myTeamRoles.containsKey(a['id']);
        final cat = a['categories'] as Map<String, dynamic>?;
        final catText = cat == null
            ? null
            : (cat['slug'] == 'other' && (a['category_other'] ?? '').toString().isNotEmpty)
                ? a['category_other'] as String
                : categoryName(context, cat);
        final links = Map<String, dynamic>.from(a['links'] as Map? ?? {});

        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: widget.embedded ? null : AppBar(
              title: Text(a['name']),
              actions: [
                if (can(a, 'page'))
                  IconButton(
                    tooltip: t.editPage,
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final changed = await Navigator.push<bool>(context,
                          MaterialPageRoute(builder: (_) => ArtistEditScreen(artist: a)));
                      if (changed == true) setState(() => _artist = loadArtist(widget.artistId));
                    },
                  ),
                if (isOwner)
                  PopupMenuButton<String>(
                    tooltip: t.moreOptions,
                    onSelected: (v) => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => v == 'team'
                            ? TeamScreen(artistId: a['id'] as String)
                            : VerificationScreen(artistId: a['id'] as String),
                      ),
                    ),
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'team', child: Text(t.team)),
                      if (a['verified'] != true)
                        PopupMenuItem(value: 'verify', child: Text(t.requestVerification)),
                    ],
                  ),
              ],
            ),
            body: NestedScrollView(
              headerSliverBuilder: (context, _) => [
                SliverToBoxAdapter(
                  child: Column(children: [
                    Stack(clipBehavior: Clip.none, alignment: Alignment.bottomCenter, children: [
                      Container(
                        height: 150,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [cs.primary, cs.secondary]),
                          image: a['cover_url'] != null
                              ? DecorationImage(image: NetworkImage(a['cover_url']), fit: BoxFit.cover)
                              : null,
                        ),
                      ),
                      Positioned(
                        bottom: -48,
                        child: CircleAvatar(
                          radius: 52,
                          backgroundColor: cs.surface,
                          child: CircleAvatar(
                            radius: 48,
                            backgroundColor: cs.primaryContainer,
                            backgroundImage: a['avatar_url'] != null ? NetworkImage(a['avatar_url']) : null,
                            child: a['avatar_url'] == null ? const Icon(Icons.person, size: 48) : null,
                          ),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 56),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Flexible(
                        child: Text(a['name'],
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                      ),
                      if (a['verified'] == true) ...[
                        const SizedBox(width: 6),
                        Tooltip(
                          message: t.verified,
                          child: Icon(Icons.verified, color: Colors.blue.shade600, semanticLabel: t.verified),
                        ),
                      ],
                    ]),
                    if (catText != null) Text(catText, style: TextStyle(color: cs.onSurfaceVariant)),
                    const SizedBox(height: 12),
                    Text(t.followers(_count ?? a['followers_count'] as int? ?? 0)),
                    const SizedBox(height: 8),
                    if (!isTeam)
                      FutureBuilder<Set<String>>(
                        future: _myFollows,
                        builder: (context, f) {
                          if (!f.hasData) return const SizedBox(height: 48);
                          final following = _following ?? f.data!.contains(a['id']);
                          return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            FollowButton(
                              artistId: a['id'] as String,
                              following: following,
                              onChanged: (v) => setState(() {
                                _following = v;
                                _count = (_count ?? a['followers_count'] as int? ?? 0) + (v ? 1 : -1);
                              }),
                            ),
                            if (a['dms_open'] == true)
                              IconButton(
                                tooltip: t.sendMessage,
                                icon: const Icon(Icons.mail_outline),
                                onPressed: () async {
                                  try {
                                    final th = await openThread(a['id'] as String);
                                    if (!context.mounted) return;
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (_) => DmThreadScreen(thread: th)));
                                  } catch (_) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text(t.dmsClosed)));
                                    }
                                  }
                                },
                              ),
                            if (following)
                              IconButton(
                                tooltip: t.notifSettings,
                                icon: const Icon(Icons.notifications_active_outlined),
                                onPressed: () => showFollowNotifSettings(context, a['id'] as String),
                              ),
                          ]);
                        },
                      ),
                    if (widget.embedded && can(a, 'page'))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final changed = await Navigator.push<bool>(
                                context, MaterialPageRoute(builder: (_) => ArtistEditScreen(artist: a)));
                            if (changed == true) setState(() => _artist = loadArtist(widget.artistId));
                          },
                          icon: const Icon(Icons.edit),
                          label: Text(t.editPage),
                        ),
                      ),
                    if ((a['bio'] ?? '').toString().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                        child: Text(a['bio'], textAlign: TextAlign.center),
                      ),
                    if (links.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Wrap(alignment: WrapAlignment.center, children: [
                          for (final e in links.entries)
                            IconButton(
                              tooltip: e.key == 'website' ? t.website : e.key,
                              icon: Icon(_icons[e.key] ?? Icons.link),
                              onPressed: () => _open(e.value as String),
                            ),
                        ]),
                      ),
                    TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.center,
                      tabs: [Tab(text: t.posts), Tab(text: t.navEvents), Tab(text: t.fansGroup)],
                    ),
                  ]),
                ),
              ],
              body: TabBarView(children: [
                PostList(key: _postsKey, loader: () => loadArtistPosts(a['id'] as String)),
                ArtistEventsList(artistId: a['id'] as String, isOwner: can(a, 'events')),
                FanGroup(artist: a, isOwner: can(a, 'moderate')),
              ]),
            ),
            floatingActionButton: !widget.embedded && can(a, 'posts')
                ? FloatingActionButton.extended(
                    onPressed: () async {
                      final ok = await Navigator.push<bool>(context,
                          MaterialPageRoute(builder: (_) => PostComposerScreen(artistId: a['id'] as String)));
                      if (ok == true) _postsKey.currentState?.reload();
                    },
                    icon: const Icon(Icons.edit_note),
                    label: Text(t.newPost),
                  )
                : null,
          ),
        );
      },
    );
  }
}

class ArtistEventsList extends StatefulWidget {
  const ArtistEventsList({super.key, required this.artistId, required this.isOwner});
  final String artistId;
  final bool isOwner;
  @override
  State<ArtistEventsList> createState() => ArtistEventsListState();
}

class ArtistEventsListState extends State<ArtistEventsList> {
  late Future<List<Map<String, dynamic>>> _list = loadArtistEvents(widget.artistId);
  void _reload() => setState(() => _list = loadArtistEvents(widget.artistId));

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _list,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        return ListView(padding: const EdgeInsets.only(bottom: 88), children: [
          if (widget.isOwner)
            Padding(
              padding: const EdgeInsets.all(12),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                onPressed: () async {
                  final ok = await Navigator.push<bool>(
                      context, MaterialPageRoute(builder: (_) => EventEditScreen(artistId: widget.artistId)));
                  if (ok == true) _reload();
                },
                icon: const Icon(Icons.add),
                label: Text(t.addEvent),
              ),
            ),
          if (snap.data!.isEmpty)
            Padding(padding: const EdgeInsets.all(32), child: Center(child: Text(t.noEvents)))
          else
            for (final e in snap.data!) EventTile(event: e, showArtist: false, onChanged: _reload),
        ]);
      },
    );
  }
}
