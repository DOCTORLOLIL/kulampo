import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/artists.dart';
import '../l10n/app_localizations.dart';

const linkKeys = ['instagram', 'facebook', 'tiktok', 'youtube', 'website'];

/// Create or edit the signed-in artist's page.
class ArtistEditScreen extends StatefulWidget {
  const ArtistEditScreen({super.key, this.artist});
  final Map<String, dynamic>? artist;
  @override
  State<ArtistEditScreen> createState() => _ArtistEditScreenState();
}

class _ArtistEditScreenState extends State<ArtistEditScreen> {
  late final _name = TextEditingController(text: widget.artist?['name'] ?? '');
  late final _bio = TextEditingController(text: widget.artist?['bio'] ?? '');
  late final _other = TextEditingController(text: widget.artist?['category_other'] ?? '');
  late final Map<String, TextEditingController> _links = {
    for (final k in linkKeys)
      k: TextEditingController(text: (widget.artist?['links'] as Map?)?[k] as String? ?? ''),
  };
  List<Map<String, dynamic>> _categories = [];
  int? _categoryId;
  String? _avatarUrl, _coverUrl;
  XFile? _avatarFile, _coverFile;
  Uint8List? _avatarBytes, _coverBytes;
  bool _busy = false;
  late bool _dmsOpen = widget.artist?['dms_open'] == true;
  late bool _groupOpen = widget.artist?['group_open'] != false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.artist?['category_id'] as int?;
    _avatarUrl = widget.artist?['avatar_url'];
    _coverUrl = widget.artist?['cover_url'];
    loadCategories().then((c) => mounted ? setState(() => _categories = c) : null);
  }

  bool get _isOther =>
      _categories.any((c) => c['id'] == _categoryId && c['slug'] == 'other');

  Future<void> _pick(bool avatar) async {
    final f = await ImagePicker().pickImage(
        source: ImageSource.gallery, maxWidth: avatar ? 800 : 1600, imageQuality: 85);
    if (f == null) return;
    final bytes = await f.readAsBytes();
    setState(() {
      if (avatar) {
        _avatarFile = f;
        _avatarBytes = bytes;
      } else {
        _coverFile = f;
        _coverBytes = bytes;
      }
    });
  }

  Future<void> _save() async {
    final t = AppLocalizations.of(context)!;
    if (_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.nameRequired)));
      return;
    }
    setState(() => _busy = true);
    try {
      if (_avatarFile != null) _avatarUrl = await uploadArtistImage(_avatarFile!, 'avatar');
      if (_coverFile != null) _coverUrl = await uploadArtistImage(_coverFile!, 'cover');
      await saveArtist({
        'name': _name.text.trim(),
        'bio': _bio.text.trim(),
        'category_id': _categoryId,
        'category_other': _isOther ? _other.text.trim() : null,
        'avatar_url': _avatarUrl,
        'cover_url': _coverUrl,
        'dms_open': _dmsOpen,
        'group_open': _groupOpen,
        'links': {
          for (final e in _links.entries)
            if (e.value.text.trim().isNotEmpty) e.key: e.value.text.trim(),
        },
      }, id: widget.artist?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.errorGeneric)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final linkLabels = {
      'instagram': 'Instagram', 'facebook': 'Facebook', 'tiktok': 'TikTok',
      'youtube': 'YouTube', 'website': t.website,
    };
    return Scaffold(
      appBar: AppBar(title: Text(widget.artist == null ? t.createPage : t.editPage)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Cover + avatar pickers
          Semantics(
            button: true,
            label: t.pickCover,
            child: InkWell(
              onTap: () => _pick(false),
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                  image: _coverFile != null || _coverUrl != null
                      ? DecorationImage(image: _pickedOrUrl(_coverBytes, _coverUrl)!, fit: BoxFit.cover)
                      : null,
                ),
                alignment: Alignment.center,
                child: _coverFile == null && _coverUrl == null
                    ? Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.image_outlined), const SizedBox(width: 8), Text(t.pickCover)])
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Semantics(
              button: true,
              label: t.pickAvatar,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _pick(true),
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: cs.secondaryContainer,
                  backgroundImage: _pickedOrUrl(_avatarBytes, _avatarUrl),
                  child: _avatarFile == null && _avatarUrl == null
                      ? const Icon(Icons.add_a_photo_outlined, size: 32)
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _name,
            maxLength: 80,
            decoration: InputDecoration(labelText: t.artistName, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<int>(
            initialValue: _categoryId,
            decoration: InputDecoration(labelText: t.category, border: const OutlineInputBorder()),
            items: [
              for (final c in _categories)
                DropdownMenuItem(value: c['id'] as int, child: Text(categoryName(context, c))),
            ],
            onChanged: (v) => setState(() => _categoryId = v),
          ),
          if (_isOther) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _other,
              maxLength: 40,
              decoration: InputDecoration(labelText: t.categoryOther, border: const OutlineInputBorder()),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _bio,
            maxLength: 1000,
            minLines: 3,
            maxLines: 6,
            decoration: InputDecoration(labelText: t.bio, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 8),
          Text(t.links, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final k in linkKeys)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TextField(
                controller: _links[k],
                keyboardType: TextInputType.url,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: linkLabels[k], border: const OutlineInputBorder()),
              ),
            ),
          SwitchListTile(
            title: Text(t.groupOpen),
            value: _groupOpen,
            onChanged: (v) => setState(() => _groupOpen = v),
          ),
          SwitchListTile(
            title: Text(t.dmsOpen),
            value: _dmsOpen,
            onChanged: (v) => setState(() => _dmsOpen = v),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: _busy ? null : _save,
            child: _busy
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(t.save),
          ),
        ],
      ),
    );
  }

  ImageProvider? _pickedOrUrl(Uint8List? bytes, String? url) {
    if (bytes != null) return MemoryImage(bytes);
    if (url != null) return NetworkImage(url);
    return null;
  }
}
