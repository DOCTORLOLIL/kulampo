import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/chat.dart' show isBlockedWord;
import '../data/posts.dart';
import '../l10n/app_localizations.dart';
import '../widgets/report.dart';
import '../widgets/edit_text.dart';

class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key, required this.postId, required this.isPostOwner});
  final String postId;
  final bool isPostOwner;
  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final _text = TextEditingController();
  late Future<List<Map<String, dynamic>>> _list = loadComments(widget.postId);
  bool _sending = false;

  void _reload() => setState(() => _list = loadComments(widget.postId));

  Future<void> _send() async {
    if (_text.text.trim().isEmpty) return;
    setState(() => _sending = true);
    try {
      await addComment(widget.postId, _text.text);
      _text.clear();
      _reload();
    } catch (e) {
      if (mounted) {
        final t = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(isBlockedWord(e) ? t.blockedWord : t.errorGeneric)));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final me = Supabase.instance.client.auth.currentUser!.id;
    return Scaffold(
      appBar: AppBar(title: Text(t.comments)),
      body: Column(children: [
        Expanded(
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: _list,
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              final list = snap.data!;
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final c = list[i];
                  final p = c['profiles'] as Map<String, dynamic>?;
                  final url = p?['avatar_url'] as String?;
                  final canDelete = c['user_id'] == me || widget.isPostOwner;
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: url != null ? NetworkImage(url) : null,
                      child: url == null ? const Icon(Icons.person) : null,
                    ),
                    title: Text(p?['display_name'] as String? ?? ''),
                    subtitle: Text(c['edited_at'] != null ? '${c['body']} · ${t.edited}' : c['body'] as String),
                    trailing: PopupMenuButton<String>(
                      tooltip: t.moreOptions,
                      onSelected: (v) async {
                        if (v == 'report') {
                          showReportDialog(context, 'comment', c['id'] as String);
                        } else if (v == 'edit') {
                          final s = await showEditDialog(context,
                              initial: c['body'] as String, save: (x) => editComment(c['id'] as String, x));
                          if (s != null) _reload();
                        } else {
                          await deleteComment(c['id'] as String);
                          _reload();
                        }
                      },
                      itemBuilder: (_) => [
                        if (c['user_id'] != me) PopupMenuItem(value: 'report', child: Text(t.report)),
                        if (c['user_id'] == me && canStillEdit(c)) PopupMenuItem(value: 'edit', child: Text(t.edit)),
                        if (canDelete) PopupMenuItem(value: 'delete', child: Text(t.delete)),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _text,
                  maxLength: 1000,
                  minLines: 1,
                  maxLines: 4,
                  decoration: InputDecoration(
                      hintText: t.writeComment, counterText: '', border: const OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: t.send,
                onPressed: _sending ? null : _send,
                icon: const Icon(Icons.send),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
