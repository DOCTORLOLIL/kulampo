import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/posts.dart';
import '../l10n/app_localizations.dart';

/// Artist writes a new post: text, up to 4 photos, YouTube link, link, optional schedule.
class PostComposerScreen extends StatefulWidget {
  const PostComposerScreen({super.key, required this.artistId});
  final String artistId;
  @override
  State<PostComposerScreen> createState() => _PostComposerScreenState();
}

class _PostComposerScreenState extends State<PostComposerScreen> {
  final _body = TextEditingController();
  final _youtube = TextEditingController();
  final _link = TextEditingController();
  final List<XFile> _files = [];
  final List<Uint8List> _previews = [];
  DateTime? _publishAt;
  bool _busy = false;

  void _msg(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _addPhotos() async {
    final left = 4 - _files.length;
    if (left <= 0) return;
    final picked = await ImagePicker().pickMultiImage(maxWidth: 1600, imageQuality: 80, limit: left);
    for (final f in picked.take(left)) {
      _files.add(f);
      _previews.add(await f.readAsBytes());
    }
    setState(() {});
  }

  Future<void> _pickSchedule() async {
    final now = DateTime.now();
    final d = await showDatePicker(
        context: context, firstDate: now, lastDate: now.add(const Duration(days: 365)), initialDate: _publishAt ?? now);
    if (d == null || !mounted) return;
    final tm = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_publishAt ?? now));
    if (tm == null) return;
    setState(() => _publishAt = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
  }

  Future<void> _publish() async {
    final t = AppLocalizations.of(context)!;
    String? ytId;
    if (_youtube.text.trim().isNotEmpty) {
      ytId = youtubeIdFromUrl(_youtube.text.trim());
      if (ytId == null) return _msg(t.invalidYoutube);
    }
    if (_body.text.trim().isEmpty && _files.isEmpty && ytId == null && _link.text.trim().isEmpty) {
      return _msg(t.emptyPost);
    }
    setState(() => _busy = true);
    try {
      final urls = <String>[];
      for (final f in _files) {
        urls.add(await uploadPostImage(f));
      }
      await createPost(
        artistId: widget.artistId,
        body: _body.text,
        images: urls,
        youtubeId: ytId,
        linkUrl: _link.text,
        publishAt: _publishAt,
      );
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      _msg(t.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      appBar: AppBar(
        title: Text(t.newPost),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: FilledButton(
              onPressed: _busy ? null : _publish,
              child: _busy
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(_publishAt == null ? t.publish : t.schedule),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _body,
            maxLength: 5000,
            minLines: 4,
            maxLines: 12,
            decoration: InputDecoration(hintText: t.whatsNew, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < _previews.length; i++)
              Stack(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(_previews[i], width: 96, height: 96, fit: BoxFit.cover),
                ),
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: IconButton.filledTonal(
                    tooltip: t.removePhoto,
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => setState(() {
                      _files.removeAt(i);
                      _previews.removeAt(i);
                    }),
                  ),
                ),
              ]),
            if (_files.length < 4)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(96, 96)),
                onPressed: _addPhotos,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: Text(t.addPhotos),
              ),
          ]),
          const SizedBox(height: 16),
          TextField(
            controller: _youtube,
            keyboardType: TextInputType.url,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: t.youtubeLink,
              prefixIcon: const Icon(Icons.play_circle_outline),
              helperText: t.comingSoonVideo,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _link,
            keyboardType: TextInputType.url,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
                labelText: t.linkUrl, prefixIcon: const Icon(Icons.link), border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: Text(_publishAt == null
                ? t.schedule
                : t.scheduledFor(DateFormat.yMMMd(lang).add_Hm().format(_publishAt!))),
            trailing: _publishAt == null
                ? null
                : IconButton(
                    tooltip: t.cancel,
                    icon: const Icon(Icons.close),
                    onPressed: () => setState(() => _publishAt = null)),
            onTap: _pickSchedule,
          ),
        ],
      ),
    );
  }
}
