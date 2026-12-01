import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:url_launcher/url_launcher.dart';

import '../data/posts.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import '../screens/comments_screen.dart';
import '../screens/youtube_player_screen.dart';
import 'artist_widgets.dart';
import 'edit_text.dart';
import 'report.dart';

/// A list of posts with likes state. Used by the feed and the artist page.
class PostList extends StatefulWidget {
  const PostList({super.key, required this.loader, this.empty, this.shrinkWrap = false});
  final Future<List<Map<String, dynamic>>> Function() loader;
  final Widget? empty;
  final bool shrinkWrap;
  @override
  State<PostList> createState() => PostListState();
}

class PostListState extends State<PostList> {
  List<Map<String, dynamic>>? _posts;
  Set<String> _liked = {};

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    try {
      final posts = await widget.loader();
      final liked = await loadMyLikes(posts.map((p) => p['id'] as String));
      if (mounted) setState(() {
        _posts = posts;
        _liked = liked;
      });
    } catch (_) {
      if (mounted) setState(() => _posts = []);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (_posts == null) return const Center(child: CircularProgressIndicator());
    if (_posts!.isEmpty) {
      return RefreshIndicator(
        onRefresh: reload,
        child: ListView(children: [
          Padding(padding: const EdgeInsets.all(32), child: Center(child: widget.empty ?? Text(t.noPostsYet))),
        ]),
      );
    }
    return RefreshIndicator(
      onRefresh: reload,
      child: ListView.builder(
        itemCount: _posts!.length,
        itemBuilder: (context, i) {
          final p = _posts![i];
          return PostCard(
            key: ValueKey(p['id']),
            post: p,
            liked: _liked.contains(p['id']),
            onDeleted: reload,
          );
        },
      ),
    );
  }
}

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.post, required this.liked, this.onDeleted});
  final Map<String, dynamic> post;
  final bool liked;
  final VoidCallback? onDeleted;
  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late bool _liked = widget.liked;
  late int _likes = widget.post['likes_count'] as int? ?? 0;

  Map<String, dynamic> get p => widget.post;

  Future<void> _toggleLike() async {
    final v = !_liked;
    setState(() {
      _liked = v;
      _likes += v ? 1 : -1;
    });
    try {
      await setLike(p['id'] as String, v);
    } catch (_) {
      if (mounted) setState(() {
        _liked = !v;
        _likes -= v ? 1 : -1;
      });
    }
  }

  Future<void> _delete() async {
    final t = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: Text(t.deletePostConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(t.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(t.delete)),
        ],
      ),
    );
    if (ok == true) {
      await deletePost(p['id'] as String);
      widget.onDeleted?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).toLanguageTag();
    final artist = p['artists'] as Map<String, dynamic>? ?? {};
    final canDelete = can(artist, 'posts') || can(artist, 'moderate');
    final canEdit = can(artist, 'posts');
    final canModerate = can(artist, 'moderate');
    final when = DateTime.parse(p['publish_at'] as String).toLocal();
    final scheduled = when.isAfter(DateTime.now());
    final whenText = DateFormat.yMMMd(lang).add_Hm().format(when);
    final images = List<String>.from(p['images'] as List? ?? []);
    final yt = p['youtube_id'] as String?;
    final link = p['link_url'] as String?;
    final avatar = artist['avatar_url'] as String?;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ListTile(
          onTap: artist['id'] != null ? () => openArtist(context, artist['id'] as String) : null,
          leading: CircleAvatar(
            backgroundImage: avatar != null ? NetworkImage(avatar) : null,
            child: avatar == null ? const Icon(Icons.person) : null,
          ),
          title: Row(children: [
            Flexible(child: Text(artist['name'] as String? ?? '', overflow: TextOverflow.ellipsis)),
            if (artist['verified'] == true) ...[
              const SizedBox(width: 4),
              Icon(Icons.verified, size: 18, color: Colors.blue.shade600, semanticLabel: t.verified),
            ],
          ]),
          subtitle: Text(
              [scheduled ? t.scheduledFor(whenText) : whenText, if (p['edited_at'] != null) t.edited].join(' · '),
              style: scheduled ? TextStyle(color: cs.tertiary, fontWeight: FontWeight.bold) : null),
          trailing: PopupMenuButton<String>(
            tooltip: t.moreOptions,
            onSelected: (v) async {
              if (v == 'delete') return _delete();
              if (v == 'report') return showReportDialog(context, 'post', p['id'] as String);
              final text = await showEditDialog(context,
                  initial: p['body'] as String? ?? '',
                  maxLength: 5000,
                  save: (s) => editPostText(p['id'] as String, s));
              if (text != null) setState(() {
                p['body'] = text;
                if (!scheduled) p['edited_at'] = DateTime.now().toUtc().toIso8601String();
              });
            },
            itemBuilder: (_) => [
              if (canEdit && (scheduled || canStillEdit(p)) && (p['body'] as String? ?? '').isNotEmpty)
                PopupMenuItem(value: 'edit', child: Text(t.edit)),
              if (canDelete) PopupMenuItem(value: 'delete', child: Text(t.deletePost))
              else PopupMenuItem(value: 'report', child: Text(t.report)),
            ],
          ),
        ),
        if ((p['body'] as String? ?? '').isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SelectableText(p['body'] as String),
          ),
        if (images.isNotEmpty) _Images(images),
        if (yt != null)
          Semantics(
            button: true,
            label: t.playVideo,
            child: InkWell(
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => YoutubePlayerScreen(videoId: yt))),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(fit: StackFit.expand, children: [
                  Image.network('https://img.youtube.com/vi/$yt/hqdefault.jpg', fit: BoxFit.cover,
                      excludeFromSemantics: true),
                  const Center(child: Icon(Icons.play_circle_fill, size: 72, color: Colors.white)),
                ]),
              ),
            ),
          ),
        if (link != null)
          ListTile(
            leading: const Icon(Icons.link),
            title: Text(link, maxLines: 1, overflow: TextOverflow.ellipsis, textDirection: TextDirection.ltr),
            onTap: () {
              final u = Uri.tryParse(link.startsWith('http') ? link : 'https://$link');
              if (u != null) launchUrl(u, mode: LaunchMode.externalApplication);
            },
          ),
        Row(children: [
          TextButton.icon(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: scheduled ? null : _toggleLike,
            icon: Icon(_liked ? Icons.favorite : Icons.favorite_border, color: _liked ? cs.secondary : null),
            label: Text('$_likes', semanticsLabel: '${t.like} $_likes'),
          ),
          TextButton.icon(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: scheduled
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => CommentsScreen(postId: p['id'] as String, isPostOwner: canModerate))),
            icon: const Icon(Icons.chat_bubble_outline),
            label: Text('${p['comments_count'] ?? 0}', semanticsLabel: '${t.comments} ${p['comments_count'] ?? 0}'),
          ),
        ]),
      ]),
    );
  }
}

class _Images extends StatelessWidget {
  const _Images(this.urls);
  final List<String> urls;

  void _open(BuildContext context, int i) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
            body: PageView(
              controller: PageController(initialPage: i),
              children: [for (final u in urls) InteractiveViewer(child: Image.network(u))],
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (urls.length == 1) {
      return Semantics(
        button: true,
        label: AppLocalizations.of(context)!.openPhoto,
        child: GestureDetector(
          onTap: () => _open(context, 0),
          child: Image.network(urls.first, fit: BoxFit.cover, excludeFromSemantics: true),
        ),
      );
    }
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 2,
      crossAxisSpacing: 2,
      children: [
        for (var i = 0; i < urls.length; i++)
          Semantics(
            button: true,
            label: '${AppLocalizations.of(context)!.openPhoto} ${i + 1}',
            child: GestureDetector(
                onTap: () => _open(context, i),
                child: Image.network(urls[i], fit: BoxFit.cover, excludeFromSemantics: true)),
          ),
      ],
    );
  }
}
