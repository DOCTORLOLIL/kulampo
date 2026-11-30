import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app_state.dart';
import '../l10n/app_localizations.dart';

const languageNames = {
  'he': 'עברית',
  'en': 'English',
  'ar': 'العربية',
  'fr': 'Français',
  'ru': 'Русский',
};

/// Changes the app language and saves it to the profile when signed in.
Future<void> setAppLanguage(String code) async {
  appLocale.value = Locale(code);
  final db = Supabase.instance.client;
  final user = db.auth.currentUser;
  if (user != null) {
    try {
      await db.from('profiles').update({'language': code}).eq('id', user.id);
    } catch (_) {}
  }
}

class LanguagePicker extends StatelessWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final current = Localizations.localeOf(context).languageCode;
    return PopupMenuButton<String>(
      tooltip: t.language,
      onSelected: setAppLanguage,
      itemBuilder: (_) => languageNames.entries
          .map((e) => CheckedPopupMenuItem(
              value: e.key, checked: e.key == current, child: Text(e.value)))
          .toList(),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.language),
          const SizedBox(width: 6),
          Text(languageNames[current] ?? current),
        ]),
      ),
    );
  }
}
