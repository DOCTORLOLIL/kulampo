import 'package:flutter/material.dart';

import '../data/team.dart';
import '../l10n/app_localizations.dart';

/// Owner manages the team: invite by email, change role, remove.
class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key, required this.artistId});
  final String artistId;
  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  late Future<List<List<Map<String, dynamic>>>> _data = _load();

  Future<List<List<Map<String, dynamic>>>> _load() =>
      Future.wait([loadTeam(widget.artistId), loadTeamInvites(widget.artistId)]);
  void _reload() => setState(() => _data = _load());
  void _snack(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _invite() async {
    final t = AppLocalizations.of(context)!;
    final email = TextEditingController();
    var role = 'editor';
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => AlertDialog(
          title: Text(t.inviteMember),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: t.email, helperText: t.inviteHint, helperMaxLines: 2),
              ),
              const SizedBox(height: 8),
              RadioGroup<String>(
                groupValue: role,
                onChanged: (v) => set(() => role = v ?? role),
                child: Column(children: [
                  for (final r in teamRoles)
                    RadioListTile<String>(value: r, title: Text(roleName(t, r)), contentPadding: EdgeInsets.zero),
                ]),
              ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(t.cancel)),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(t.inviteMember)),
          ],
        ),
      ),
    );
    if (ok != true) return;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.text.trim())) return _snack(t.emailInvalid);
    try {
      await inviteMember(widget.artistId, email.text, role);
      _snack(t.inviteSent);
      _reload();
    } catch (_) {
      _snack(t.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.team)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _invite,
        icon: const Icon(Icons.person_add_alt),
        label: Text(t.inviteMember),
      ),
      body: FutureBuilder<List<List<Map<String, dynamic>>>>(
        future: _data,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final members = snap.data![0], invites = snap.data![1];
          return ListView(padding: const EdgeInsets.only(bottom: 88), children: [
            for (final m in members)
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: (m['profiles']?['avatar_url'] as String?) != null
                      ? NetworkImage(m['profiles']['avatar_url'] as String)
                      : null,
                  child: m['profiles']?['avatar_url'] == null ? const Icon(Icons.person) : null,
                ),
                title: Text(m['profiles']?['display_name'] as String? ?? ''),
                subtitle: Text(roleName(t, m['role'] as String)),
                trailing: PopupMenuButton<String>(
                  tooltip: t.moreOptions,
                  onSelected: (v) async {
                    if (v == 'remove') {
                      await removeMember(widget.artistId, m['user_id'] as String);
                    } else {
                      await changeMemberRole(widget.artistId, m['user_id'] as String, v);
                    }
                    _reload();
                  },
                  itemBuilder: (_) => [
                    for (final r in teamRoles)
                      CheckedPopupMenuItem(value: r, checked: m['role'] == r, child: Text(roleName(t, r))),
                    const PopupMenuDivider(),
                    PopupMenuItem(value: 'remove', child: Text(t.remove)),
                  ],
                ),
              ),
            for (final i in invites)
              ListTile(
                leading: const CircleAvatar(child: Icon(Icons.mail_outline)),
                title: Text(i['email'] as String, textDirection: TextDirection.ltr),
                subtitle: Text('${roleName(t, i['role'] as String)} · ${t.invitePending}'),
                trailing: IconButton(
                  tooltip: t.remove,
                  icon: const Icon(Icons.close),
                  onPressed: () async {
                    await cancelInvite(i['id'] as String);
                    _reload();
                  },
                ),
              ),
          ]);
        },
      ),
    );
  }
}
