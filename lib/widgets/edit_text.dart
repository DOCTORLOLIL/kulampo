import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';

/// Edits are allowed for 24h after posting (the server checks the exact rules).
bool canStillEdit(Map<String, dynamic> row) {
  final created = DateTime.tryParse(row['created_at'] as String? ?? '');
  return created != null && DateTime.now().toUtc().difference(created.toUtc()) < const Duration(hours: 24);
}

/// Server error → friendly text.
String editErrorText(AppLocalizations t, Object e) {
  final m = e is PostgrestException ? e.message : '$e';
  if (m.contains('edit_too_big')) return t.editTooBig;
  if (m.contains('edit_window_closed')) return t.editWindowClosed;
  if (m.contains('edit_text_only')) return t.editTextOnly;
  if (m.contains('blocked_word')) return t.blockedWord;
  return t.errorGeneric;
}

/// Opens a small editor and saves through [save]. Returns the new text, or null.
Future<String?> showEditDialog(
  BuildContext context, {
  required String initial,
  required Future<void> Function(String text) save,
  int maxLength = 1000,
}) async {
  final t = AppLocalizations.of(context)!;
  final c = TextEditingController(text: initial);
  String? result;
  await showDialog(
    context: context,
    builder: (dc) {
      var busy = false;
      String? error;
      return StatefulBuilder(
        builder: (dc, set) => AlertDialog(
          title: Text(t.edit),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: c, autofocus: true, minLines: 2, maxLines: 8, maxLength: maxLength),
            Text(error ?? t.editHint,
                style: TextStyle(color: error != null ? Theme.of(dc).colorScheme.error : null, fontSize: 13)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dc), child: Text(t.cancel)),
            FilledButton(
              onPressed: busy
                  ? null
                  : () async {
                      set(() => busy = true);
                      try {
                        await save(c.text.trim());
                        result = c.text.trim();
                        if (dc.mounted) Navigator.pop(dc);
                      } catch (e) {
                        set(() {
                          busy = false;
                          error = editErrorText(t, e);
                        });
                      }
                    },
              child: Text(t.save),
            ),
          ],
        ),
      );
    },
  );
  return result;
}
