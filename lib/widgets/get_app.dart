import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../app_state.dart';
import '../l10n/app_localizations.dart';

/// QR code to download the app. Shown only in the browser version.
class GetAppCard extends StatelessWidget {
  const GetAppCard({super.key, this.size = 160});
  final double size;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();
    final t = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(t.getTheApp, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(8),
            child: QrImageView(
              data: appDownloadUrl,
              size: size,
              backgroundColor: Colors.white,
              semanticsLabel: t.scanToDownload,
            ),
          ),
          const SizedBox(height: 8),
          Text(t.scanToDownload, textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

/// App-bar button (web only) that opens the QR in a dialog.
class GetAppButton extends StatelessWidget {
  const GetAppButton({super.key});
  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();
    final t = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: t.getTheApp,
      icon: const Icon(Icons.qr_code_2),
      onPressed: () => showDialog(
        context: context,
        builder: (c) => const Dialog(child: GetAppCard(size: 220)),
      ),
    );
  }
}
