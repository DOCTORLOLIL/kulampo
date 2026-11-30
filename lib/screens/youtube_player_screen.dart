import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../l10n/app_localizations.dart';

/// In-app YouTube player with full-screen button.
class YoutubePlayerScreen extends StatefulWidget {
  const YoutubePlayerScreen({super.key, required this.videoId});
  final String videoId;
  @override
  State<YoutubePlayerScreen> createState() => _YoutubePlayerScreenState();
}

class _YoutubePlayerScreenState extends State<YoutubePlayerScreen> {
  late final _controller = YoutubePlayerController.fromVideoId(
    videoId: widget.videoId,
    autoPlay: true,
    params: const YoutubePlayerParams(showFullscreenButton: true, strictRelatedVideos: true),
  );

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return YoutubePlayerScaffold(
      controller: _controller,
      builder: (context, player) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          player,
          const SizedBox(height: 16),
          // Some owners block playback outside YouTube — this is the fallback.
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white, minimumSize: const Size(48, 48)),
            onPressed: () => launchUrl(Uri.parse('https://www.youtube.com/watch?v=${widget.videoId}'),
                mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.open_in_new),
            label: Text(t.openInYoutube),
          ),
        ]),
      ),
    );
  }
}
