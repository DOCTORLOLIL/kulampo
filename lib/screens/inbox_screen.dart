import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/chat.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import 'dm_thread_screen.dart';

/// Bottom tab "Messages": all private conversations (as a fan and as an artist).
class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});
  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  late Future<List<Map<String, dynamic>>> _list = loadThreads();
  Future<void> _reload() async => setState(() => _list = loadThreads());

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).toLanguageTag();
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _list,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final list = snap.data!;
        if (list.isEmpty) return Center(child: Text(t.noMessages));
        return RefreshIndicator(
          onRefresh: _reload,
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final th = list[i];
              final artist = th['artists'] as Map<String, dynamic>? ?? {};
              final fan = th['profiles'] as Map<String, dynamic>? ?? {};
              final iAmArtist = can(artist, 'dms');
              final name = (iAmArtist ? fan['display_name'] : artist['name']) as String? ?? '';
              final url = (iAmArtist ? fan['avatar_url'] : artist['avatar_url']) as String?;
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: url != null ? NetworkImage(url) : null,
                  child: url == null ? const Icon(Icons.person) : null,
                ),
                title: Text(name),
                subtitle: Text(th['last_body'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: Text(DateFormat.MMMd(lang).format(DateTime.parse(th['last_at'] as String).toLocal())),
                onTap: () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (_) => DmThreadScreen(thread: th)));
                  _reload();
                },
              );
            },
          ),
        );
      },
    );
  }
}
