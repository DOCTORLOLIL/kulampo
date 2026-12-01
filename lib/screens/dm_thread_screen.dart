import 'package:flutter/material.dart';

import '../data/chat.dart';
import '../data/team.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chat_view.dart';
import '../widgets/edit_text.dart';
import '../widgets/report.dart';

/// Private conversation between a fan and an artist.
class DmThreadScreen extends StatefulWidget {
  const DmThreadScreen({super.key, required this.thread});
  final Map<String, dynamic> thread;
  @override
  State<DmThreadScreen> createState() => _DmThreadScreenState();
}

class _DmThreadScreenState extends State<DmThreadScreen> {
  Map<String, dynamic> get th => widget.thread;
  Map<String, dynamic> get artist => th['artists'] as Map<String, dynamic>? ?? {};
  Map<String, dynamic> get fan => th['profiles'] as Map<String, dynamic>? ?? {};
  bool get iAmArtist => can(artist, 'dms');

  @override
  void initState() {
    super.initState();
    markThreadRead(th['id'] as String).catchError((_) {});
  }

  void _snack(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final other = iAmArtist ? fan : artist;
    final name = (iAmArtist ? other['display_name'] : other['name']) as String? ?? '';
    final url = other['avatar_url'] as String?;
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          CircleAvatar(
            radius: 16,
            backgroundImage: url != null ? NetworkImage(url) : null,
            child: url == null ? const Icon(Icons.person, size: 18) : null,
          ),
          const SizedBox(width: 8),
          Flexible(child: Text(name, overflow: TextOverflow.ellipsis)),
        ]),
        actions: [
          PopupMenuButton<String>(
            tooltip: t.moreOptions,
            onSelected: (v) async {
              if (v == 'report') {
                showReportDialog(context, iAmArtist ? 'user' : 'artist', (iAmArtist ? fan['id'] : artist['id']) as String);
              } else if (v == 'block') {
                iAmArtist
                    ? await artistBlockUser(artist['id'] as String, fan['id'] as String)
                    : await blockUser(artist['owner_id'] as String);
                _snack(t.userBlocked);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'report', child: Text(t.report)),
              PopupMenuItem(value: 'block', child: Text(iAmArtist ? t.blockFromGroup : t.blockUser)),
            ],
          ),
        ],
      ),
      body: ChatView(
        stream: dmStream(th['id'] as String),
        senderKey: 'sender_id',
        highlightUserId: artist['owner_id'] as String?,
        onSend: (s) => sendDm(th['id'] as String, s),
        actionsFor: (m) => [
          if (m['sender_id'] == myId && canStillEdit(m))
            MsgAction(t.edit, Icons.edit_outlined, () async {
              await showEditDialog(context, initial: m['body'] as String, save: (s) => editDm(m['id'] as String, s));
            }),
          if (m['sender_id'] != myId)
            MsgAction(t.report, Icons.flag_outlined, () => showReportDialog(context, 'message', m['id'] as String)),
        ],
      ),
    );
  }
}
