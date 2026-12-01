import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_state.dart';
import '../data/team.dart';
import '../push.dart';
import '../l10n/app_localizations.dart';
import '../widgets/language_picker.dart';
import '../widgets/legal_links.dart';
import '../widgets/notif_settings.dart';
import '../widgets/artist_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.profile, required this.onChanged});
  final Map<String, dynamic> profile;
  final VoidCallback onChanged;
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _name = TextEditingController(text: widget.profile['display_name'] as String? ?? '');
  SupabaseClient get _db => Supabase.instance.client;

  void _msg(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _save() async {
    final t = AppLocalizations.of(context)!;
    try {
      await _db.from('profiles').update({'display_name': _name.text.trim()}).eq('id', _db.auth.currentUser!.id);
      _msg(t.saved);
      widget.onChanged();
    } catch (_) {
      _msg(t.errorGeneric);
    }
  }

  Future<void> _deleteAccount() async {
    final t = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(t.deleteAccount),
        content: Text(t.deleteAccountConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(t.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(c).colorScheme.error),
            onPressed: () => Navigator.pop(c, true),
            child: Text(t.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _db.rpc('delete_my_account');
      await _db.auth.signOut();
    } catch (_) {
      if (mounted) _msg(t.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final role = widget.profile['role'] == 'artist' ? t.iAmArtist : t.iAmFan;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _name,
          decoration: InputDecoration(labelText: t.displayName, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: FilledButton(onPressed: _save, child: Text(t.save)),
        ),
        const SizedBox(height: 16),
        const _TeamSection(),
        ListTile(leading: const Icon(Icons.badge_outlined), title: Text(t.role), subtitle: Text(role)),
        if (widget.profile['role'] == 'artist' || myTeamRoles.isNotEmpty)
          ListTile(
            leading: Icon(Icons.mic, color: Theme.of(context).colorScheme.primary),
            title: Text(t.artistMode),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).popUntil((r) => r.isFirst);
              artistMode.value = true;
            },
          ),
        ListTile(leading: const Icon(Icons.language), title: Text(t.language), trailing: const LanguagePicker()),
        const MyRegionTile(),
        ListTile(
          leading: const Icon(Icons.privacy_tip_outlined),
          title: Text(t.privacyPolicy),
          onTap: () => openLegal(context, 'privacy'),
        ),
        ListTile(
          leading: const Icon(Icons.gavel_outlined),
          title: Text(t.termsOfUse),
          onTap: () => openLegal(context, 'terms'),
        ),
        ListTile(
          leading: const Icon(Icons.accessibility_new),
          title: Text(t.accessibility),
          onTap: () => launchUrl(Uri.parse('https://bulu.ltd/accessibility/')),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.logout),
          title: Text(t.logout),
          onTap: () async {
            await removePushToken();
            await _db.auth.signOut();
          },
        ),
        ListTile(
          leading: Icon(Icons.delete_forever, color: Theme.of(context).colorScheme.error),
          title: Text(t.deleteAccount, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          onTap: _deleteAccount,
        ),
      ],
    );
  }
}

/// Team invites waiting for me + pages I'm on the team of.
class _TeamSection extends StatefulWidget {
  const _TeamSection();
  @override
  State<_TeamSection> createState() => _TeamSectionState();
}

class _TeamSectionState extends State<_TeamSection> {
  late Future<List<List<Map<String, dynamic>>>> _data = _load();
  Future<List<List<Map<String, dynamic>>>> _load() => Future.wait([loadMyInvites(), loadMyTeamArtists()]);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return FutureBuilder<List<List<Map<String, dynamic>>>>(
      future: _data,
      builder: (context, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final invites = snap.data![0], teams = snap.data![1];
        return Column(children: [
          for (final i in invites)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.invitedToTeam(i['artists']?['name'] as String? ?? ''),
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(roleName(t, i['role'] as String)),
                  const SizedBox(height: 8),
                  Row(children: [
                    FilledButton(
                      onPressed: () async {
                        await acceptInvite(i['id'] as String);
                        setState(() => _data = _load());
                      },
                      child: Text(t.accept),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () async {
                        await cancelInvite(i['id'] as String);
                        setState(() => _data = _load());
                      },
                      child: Text(t.decline),
                    ),
                  ]),
                ]),
              ),
            ),
          if (teams.isNotEmpty) ...[
            ListTile(title: Text(t.myTeams, style: Theme.of(context).textTheme.titleMedium)),
            for (final a in teams)
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: a['avatar_url'] != null ? NetworkImage(a['avatar_url'] as String) : null,
                  child: a['avatar_url'] == null ? const Icon(Icons.person) : null,
                ),
                title: Text(a['name'] as String),
                subtitle: Text(roleName(t, a['_role'] as String)),
                onTap: () => openArtist(context, a['id'] as String),
                trailing: PopupMenuButton<String>(
                  tooltip: t.moreOptions,
                  onSelected: (_) async {
                    await removeMember(a['id'] as String, Supabase.instance.client.auth.currentUser!.id);
                    await refreshMyTeamRoles();
                    setState(() => _data = _load());
                  },
                  itemBuilder: (_) => [PopupMenuItem(value: 'leave', child: Text(t.leaveTeam))],
                ),
              ),
            const Divider(),
          ],
        ]);
      },
    );
  }
}
