import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/notifications.dart';
import '../l10n/app_localizations.dart';
import '../widgets/artist_widgets.dart';
import '../widgets/event_widgets.dart';
import 'page_request_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late Future<List<Map<String, dynamic>>> _list = loadNotifications();

  @override
  void initState() {
    super.initState();
    // Mark as read after loading, so the unread dots still show this time.
    _list.then((_) => markAllRead()).catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      appBar: AppBar(title: Text(t.notifications)),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _list,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          if (list.isEmpty) return Center(child: Text(t.noNotifications));
          return RefreshIndicator(
            onRefresh: () async => setState(() => _list = loadNotifications()),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final n = list[i];
                final a = n['artists'] as Map<String, dynamic>? ?? {};
                final ev = n['events'] as Map<String, dynamic>?;
                final name = a['name'] as String? ?? '';
                final unread = n['read_at'] == null;
                final url = a['avatar_url'] as String?;
                final isSystem = n['type'] == 'system';
                final body = n['body'] as String? ?? '';
                final isPageReq = body.startsWith('page_request:');
                final text = isPageReq
                    ? switch (body) {
                        'page_request:approved' => t.requestApproved,
                        'page_request:rejected' => t.requestDeclined,
                        _ => t.requestNeedsInfo,
                      }
                    : isSystem
                    ? body
                    : n['type'] == 'event' && ev != null
                        ? t.notifNewEvent(name, ev['title'] as String)
                        : t.notifNewPost(name);
                return ListTile(
                  tileColor: unread ? cs.primaryContainer.withValues(alpha: 0.35) : null,
                  leading: isSystem
                      ? CircleAvatar(backgroundColor: cs.primary, child: Icon(Icons.campaign, color: cs.onPrimary))
                      : CircleAvatar(
                          backgroundImage: url != null ? NetworkImage(url) : null,
                          child: url == null ? const Icon(Icons.person) : null,
                        ),
                  title: Text(text, style: unread ? const TextStyle(fontWeight: FontWeight.bold) : null),
                  subtitle: Text(DateFormat.MMMd(lang).add_Hm().format(DateTime.parse(n['created_at']).toLocal())),
                  trailing: isSystem ? null : Icon(n['type'] == 'event' ? Icons.event : Icons.article_outlined),
                  onTap: () {
                    if (isPageReq) {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const PageRequestScreen()));
                    } else if (n['type'] == 'event' && ev != null) {
                      showEventSheet(context, {...ev, 'artists': a});
                    } else if (a['id'] != null) {
                      openArtist(context, a['id'] as String);
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
