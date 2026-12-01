import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';

void openLegal(BuildContext context, String page) {
  final lang = Localizations.localeOf(context).languageCode;
  launchUrl(Uri.parse('https://kulampo.biz/$page/?lang=$lang'));
}

/// Small "By signing up you agree…" line with two links.
class AgreeTermsLine extends StatelessWidget {
  const AgreeTermsLine({super.key});
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Column(children: [
      Text(t.agreeTerms, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
      Wrap(alignment: WrapAlignment.center, children: [
        TextButton(onPressed: () => openLegal(context, 'terms'), child: Text(t.termsOfUse)),
        TextButton(onPressed: () => openLegal(context, 'privacy'), child: Text(t.privacyPolicy)),
      ]),
    ]);
  }
}
