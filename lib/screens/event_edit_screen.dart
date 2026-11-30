import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/events.dart';
import '../l10n/app_localizations.dart';
import 'location_picker_screen.dart';

class EventEditScreen extends StatefulWidget {
  const EventEditScreen({super.key, required this.artistId, this.event});
  final String artistId;
  final Map<String, dynamic>? event;
  @override
  State<EventEditScreen> createState() => _EventEditScreenState();
}

class _EventEditScreenState extends State<EventEditScreen> {
  Map<String, dynamic>? get e => widget.event;
  late final _title = TextEditingController(text: e?['title'] ?? '');
  late final _venue = TextEditingController(text: e?['venue'] ?? '');
  late final _city = TextEditingController(text: e?['city'] ?? '');
  late final _tickets = TextEditingController(text: e?['ticket_url'] ?? '');
  late final _notes = TextEditingController(text: e?['notes'] ?? '');
  late String _kind = e?['kind'] ?? 'show';
  late DateTime? _startsAt = e == null ? null : DateTime.parse(e!['starts_at']).toLocal();
  late Place? _place = e?['lat'] == null
      ? null
      : Place(e!['address'] ?? '', (e!['lat'] as num).toDouble(), (e!['lng'] as num).toDouble());
  bool _busy = false;

  void _msg(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
        context: context, firstDate: now, lastDate: now.add(const Duration(days: 730)), initialDate: _startsAt ?? now);
    if (d == null || !mounted) return;
    final tm = await showTimePicker(
        context: context, initialTime: _startsAt != null ? TimeOfDay.fromDateTime(_startsAt!) : const TimeOfDay(hour: 20, minute: 0));
    if (tm == null) return;
    setState(() => _startsAt = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
  }

  Future<void> _pickPlace() async {
    final p = await Navigator.push<Place>(
        context, MaterialPageRoute(builder: (_) => LocationPickerScreen(initial: _place)));
    if (p == null) return;
    setState(() {
      _place = p;
      if (_city.text.isEmpty && p.city != null) _city.text = p.city!;
    });
  }

  Future<void> _save() async {
    final t = AppLocalizations.of(context)!;
    if (_title.text.trim().isEmpty || _startsAt == null) return _msg(t.titleRequired);
    setState(() => _busy = true);
    String? clean(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    try {
      await saveEvent({
        'artist_id': widget.artistId,
        'title': _title.text.trim(),
        'kind': _kind,
        'starts_at': _startsAt!.toUtc().toIso8601String(),
        'venue': clean(_venue),
        'city': clean(_city),
        'address': _place?.name,
        'lat': _place?.lat,
        'lng': _place?.lng,
        'ticket_url': clean(_tickets),
        'notes': clean(_notes),
      }, id: e?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      _msg(t.errorGeneric);
    }
  }

  Future<void> _delete() async {
    await deleteEvent(e!['id']);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).toLanguageTag();
    InputDecoration dec(String l, [IconData? i]) =>
        InputDecoration(labelText: l, prefixIcon: i == null ? null : Icon(i), border: const OutlineInputBorder());
    return Scaffold(
      appBar: AppBar(
        title: Text(e == null ? t.addEvent : t.editEvent),
        actions: [
          if (e != null)
            IconButton(tooltip: t.deleteEvent, icon: const Icon(Icons.delete_outline), onPressed: _busy ? null : _delete),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _title, maxLength: 120, decoration: dec(t.eventTitle)),
          DropdownButtonFormField<String>(
            initialValue: _kind,
            decoration: dec(t.eventKind),
            items: [for (final k in eventKinds) DropdownMenuItem(value: k, child: Text(kindName(t, k)))],
            onChanged: (v) => setState(() => _kind = v ?? 'show'),
          ),
          const SizedBox(height: 12),
          ListTile(
            shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).colorScheme.outline), borderRadius: BorderRadius.circular(4)),
            leading: const Icon(Icons.event),
            title: Text(_startsAt == null ? t.dateTime : DateFormat.yMMMEd(lang).add_Hm().format(_startsAt!)),
            onTap: _pickDate,
          ),
          const SizedBox(height: 12),
          TextField(controller: _venue, maxLength: 120, decoration: dec(t.venue, Icons.storefront_outlined)),
          TextField(controller: _city, maxLength: 80, decoration: dec(t.city, Icons.location_city)),
          ListTile(
            shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).colorScheme.outline), borderRadius: BorderRadius.circular(4)),
            leading: const Icon(Icons.map_outlined),
            title: Text(t.location),
            subtitle: _place == null ? null : Text(_place!.name, maxLines: 2, overflow: TextOverflow.ellipsis),
            onTap: _pickPlace,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _tickets,
            keyboardType: TextInputType.url,
            textDirection: TextDirection.ltr,
            decoration: dec(t.ticketsLink, Icons.confirmation_number_outlined),
          ),
          const SizedBox(height: 12),
          TextField(controller: _notes, maxLength: 1000, minLines: 2, maxLines: 5, decoration: dec(t.notes)),
          const SizedBox(height: 8),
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
}
