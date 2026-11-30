import 'package:flutter/material.dart';

import '../data/artists.dart';
import '../l10n/app_localizations.dart';
import '../screens/artist_page_screen.dart';

void openArtist(BuildContext context, String id) =>
    Navigator.push(context, MaterialPageRoute(builder: (_) => ArtistPageScreen(artistId: id)));

/// Round photo with the name underneath (popular row, pick screen, my artists).
class ArtistCircle extends StatelessWidget {
  const ArtistCircle({super.key, required this.artist, this.onTap, this.selected = false});
  final Map<String, dynamic> artist;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final url = artist['avatar_url'] as String?;
    return Semantics(
      button: true,
      selected: selected,
      label: artist['name'] as String,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap ?? () => openArtist(context, artist['id'] as String),
        child: SizedBox(
          width: 88,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Stack(children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [cs.primary, cs.secondary]),
                  ),
                  child: CircleAvatar(
                    radius: 34,
                    backgroundColor: cs.surface,
                    backgroundImage: url != null ? NetworkImage(url) : null,
                    child: url == null ? const Icon(Icons.person, size: 32) : null,
                  ),
                ),
                if (selected)
                  PositionedDirectional(
                    end: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: cs.primary,
                      child: Icon(Icons.check, size: 16, color: cs.onPrimary),
                    ),
                  ),
              ]),
              const SizedBox(height: 6),
              Text(artist['name'] as String,
                  maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Follow / Following button. Keeps its own state.
class FollowButton extends StatefulWidget {
  const FollowButton({super.key, required this.artistId, required this.following, this.onChanged});
  final String artistId;
  final bool following;
  final ValueChanged<bool>? onChanged;
  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  late bool _following = widget.following;
  bool _busy = false;

  @override
  void didUpdateWidget(FollowButton old) {
    super.didUpdateWidget(old);
    if (old.following != widget.following) _following = widget.following;
  }

  Future<void> _toggle() async {
    setState(() => _busy = true);
    try {
      _following ? await unfollow(widget.artistId) : await follow(widget.artistId);
      setState(() => _following = !_following);
      widget.onChanged?.call(_following);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.errorGeneric)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return _following
        ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: _busy ? null : _toggle,
            icon: const Icon(Icons.check),
            label: Text(t.following))
        : FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: _busy ? null : _toggle,
            icon: const Icon(Icons.add),
            label: Text(t.follow));
  }
}

/// List row: photo, name, check, category, followers, follow button.
class ArtistTile extends StatelessWidget {
  const ArtistTile({super.key, required this.artist, required this.following, this.onFollowChanged});
  final Map<String, dynamic> artist;
  final bool following;
  final ValueChanged<bool>? onFollowChanged;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final url = artist['avatar_url'] as String?;
    final cat = artist['categories'] as Map<String, dynamic>?;
    final sub = [
      if (cat != null) categoryName(context, cat),
      t.followers(artist['followers_count'] as int? ?? 0),
    ].join(' · ');
    return ListTile(
      minVerticalPadding: 12,
      onTap: () => openArtist(context, artist['id'] as String),
      leading: CircleAvatar(
        radius: 24,
        backgroundImage: url != null ? NetworkImage(url) : null,
        child: url == null ? const Icon(Icons.person) : null,
      ),
      title: Row(children: [
        Flexible(child: Text(artist['name'] as String, overflow: TextOverflow.ellipsis)),
        if (artist['verified'] == true) ...[
          const SizedBox(width: 4),
          Icon(Icons.verified, size: 18, color: Colors.blue.shade600, semanticLabel: t.verified),
        ],
      ]),
      subtitle: Text(sub),
      trailing: FollowButton(
          artistId: artist['id'] as String, following: following, onChanged: onFollowChanged),
    );
  }
}
