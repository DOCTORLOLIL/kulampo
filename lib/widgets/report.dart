import 'package:flutter/material.dart';

import '../data/posts.dart';
import '../l10n/app_localizations.dart';

/// Asks for a reason and sends a report (post / comment / artist / user / message).
Future<void> showReportDialog(BuildContext context, String type, String id) async {
  final t = AppLocalizations.of(context)!;
  final reasons = {
    'spam': t.reasonSpam,
    'offensive': t.reasonOffensive,
    'fake': t.reasonFake,
    'other': t.reasonOther,
  };
  final reason = await showDialog<String>(
    context: context,
    builder: (c) => SimpleDialog(
      title: Text(t.reportReason),
      children: [
        for (final e in reasons.entries)
          SimpleDialogOption(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            onPressed: () => Navigator.pop(c, e.key),
            child: Text(e.value),
          ),
      ],
    ),
  );
  if (reason == null || !context.mounted) return;
  try {
    await sendReport(type, id, reason);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.reportSent)));
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.errorGeneric)));
    }
  }
}
