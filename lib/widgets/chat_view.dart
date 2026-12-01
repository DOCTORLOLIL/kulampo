import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/chat.dart';
import '../l10n/app_localizations.dart';

/// One action in the long-press menu of a message.
class MsgAction {
  MsgAction(this.label, this.icon, this.run);
  final String label;
  final IconData icon;
  final Future<void> Function() run;
}

/// Real-time chat list + input. Used by the fans group and private messages.
class ChatView extends StatefulWidget {
  const ChatView({
    super.key,
    required this.stream,
    required this.onSend,
    required this.senderKey,
    this.actionsFor,
    this.disabledReason,
    this.highlightUserId,
    this.header,
  });
  final Stream<List<Map<String, dynamic>>> stream;
  final Future<void> Function(String text) onSend;
  final String senderKey; // 'user_id' or 'sender_id'
  final List<MsgAction> Function(Map<String, dynamic> msg)? actionsFor;
  final String? disabledReason; // when set, input is replaced by this text
  final String? highlightUserId; // e.g. the artist owner, shown with a badge
  final Widget? header;
  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final _text = TextEditingController();
  Set<String> _blocked = {};
  Map<String, Map<String, dynamic>> _people = {};
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    loadMyUserBlocks().then((b) => mounted ? setState(() => _blocked = b) : null);
  }

  Future<void> _send() async {
    final t = AppLocalizations.of(context)!;
    final s = _text.text.trim();
    if (s.isEmpty) return;
    setState(() => _sending = true);
    try {
      await widget.onSend(s);
      _text.clear();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(isBlockedWord(e) ? t.blockedWord : t.errorGeneric)));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  void _menu(Map<String, dynamic> m) {
    final actions = widget.actionsFor?.call(m) ?? [];
    if (actions.isEmpty) return;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final a in actions)
            ListTile(
              leading: Icon(a.icon),
              title: Text(a.label),
              onTap: () async {
                Navigator.pop(c);
                await a.run();
                final b = await loadMyUserBlocks();
                if (mounted) setState(() => _blocked = b);
              },
            ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).toLanguageTag();
    return Column(children: [
      if (widget.header != null) widget.header!,
      Expanded(
        child: StreamBuilder<List<Map<String, dynamic>>>(
          stream: widget.stream,
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final msgs = snap.data!.where((m) => !_blocked.contains(m[widget.senderKey])).toList();
            final ids = msgs.map((m) => m[widget.senderKey] as String).toSet();
            if (ids.any((i) => !_people.containsKey(i))) {
              loadPeople(ids).then((p) => mounted ? setState(() => _people = Map.of(p)) : null);
            }
            if (msgs.isEmpty) return Center(child: Text(t.noMessages));
            return ListView.builder(
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: msgs.length,
              itemBuilder: (context, i) {
                final m = msgs[i];
                final sender = m[widget.senderKey] as String;
                final mine = sender == myId;
                final person = _people[sender];
                final isArtist = sender == widget.highlightUserId;
                return Align(
                  alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                  child: GestureDetector(
                    onLongPress: () => _menu(m),
                    child: Semantics(
                      onLongPressHint: t.moreOptions,
                      child: Container(
                        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: mine ? cs.primary : (isArtist ? cs.tertiaryContainer : cs.surfaceContainerHighest),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          if (!mine)
                            Text(
                              [person?['display_name'] ?? '…', if (isArtist) '· ${t.artistBadge}'].join(' '),
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: cs.primary),
                            ),
                          Text(m['body'] as String, style: TextStyle(color: mine ? cs.onPrimary : null)),
                          Text(
                            [DateFormat.Hm(lang).format(DateTime.parse(m['created_at'] as String).toLocal()),
                              if (m['edited_at'] != null) t.edited].join(' · '),
                            style: TextStyle(fontSize: 11, color: mine ? cs.onPrimary.withValues(alpha: 0.8) : cs.onSurfaceVariant),
                          ),
                        ]),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      SafeArea(
        top: false,
        child: widget.disabledReason != null
            ? Padding(
                padding: const EdgeInsets.all(16),
                child: Text(widget.disabledReason!, textAlign: TextAlign.center),
              )
            : Padding(
                padding: const EdgeInsets.all(8),
                child: Row(children: [
                  Expanded(
                    child: TextField(
                      controller: _text,
                      maxLength: 1000,
                      minLines: 1,
                      maxLines: 4,
                      decoration: InputDecoration(
                          hintText: t.writeMessage, counterText: '', border: const OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(tooltip: t.send, onPressed: _sending ? null : _send, icon: const Icon(Icons.send)),
                ]),
              ),
      ),
    ]);
  }
}
