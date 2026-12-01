import 'package:flutter/material.dart';

import '../data/artists.dart';
import '../data/chat.dart';
import '../l10n/app_localizations.dart';
import 'chat_view.dart';
import 'edit_text.dart';
import 'report.dart';

/// "Fans group" tab on an artist page.
class FanGroup extends StatefulWidget {
  const FanGroup({super.key, required this.artist, required this.isOwner});
  final Map<String, dynamic> artist;
  final bool isOwner;
  @override
  State<FanGroup> createState() => _FanGroupState();
}

class _FanGroupState extends State<FanGroup> {
  late bool _open = widget.artist['group_open'] != false;
  bool? _following, _blocked;

  String get _artistId => widget.artist['id'] as String;

  @override
  void initState() {
    super.initState();
    if (!widget.isOwner) {
      loadMyFollowIds().then((f) => mounted ? setState(() => _following = f.contains(_artistId)) : null);
      amIBlockedBy(_artistId).then((b) => mounted ? setState(() => _blocked = b) : null);
    }
  }

  void _snack(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (!_open && !widget.isOwner) return Center(child: Text(t.groupClosed));
    String? reason;
    if (!widget.isOwner) {
      if (_blocked == true) {
        reason = t.blockedByArtist;
      } else if (_following == false) {
        reason = t.followToChat;
      }
    }
    return ChatView(
      key: ValueKey(_artistId),
      stream: groupStream(_artistId),
      senderKey: 'user_id',
      highlightUserId: widget.artist['owner_id'] as String?,
      onSend: (s) => sendGroupMessage(_artistId, s),
      disabledReason: reason,
      header: widget.isOwner
          ? SwitchListTile(
              title: Text(t.groupOpen),
              value: _open,
              onChanged: (v) async {
                setState(() => _open = v);
                await setGroupOpen(_artistId, v);
              },
            )
          : null,
      actionsFor: (m) {
        final sender = m['user_id'] as String;
        final mine = sender == myId;
        return [
          if (!mine) MsgAction(t.report, Icons.flag_outlined, () => showReportDialog(context, 'message', m['id'] as String)),
          if (mine && canStillEdit(m))
            MsgAction(t.edit, Icons.edit_outlined, () async {
              await showEditDialog(context, initial: m['body'] as String, save: (s) => editGroupMessage(m['id'] as String, s));
            }),
          if (mine || widget.isOwner) MsgAction(t.delete, Icons.delete_outline, () => deleteGroupMessage(m['id'] as String)),
          if (!mine && widget.isOwner)
            MsgAction(t.blockFromGroup, Icons.block, () async {
              await artistBlockUser(_artistId, sender);
              _snack(t.userBlocked);
            }),
          if (!mine && !widget.isOwner)
            MsgAction(t.blockUser, Icons.block, () async {
              await blockUser(sender);
              _snack(t.userBlocked);
            }),
        ];
      },
    );
  }
}
