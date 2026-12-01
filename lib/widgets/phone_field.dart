import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

const _codes = ['+972', '+1', '+44', '+33', '+7', '+380', '+971', '+20', '+962', '+49', '+34', '+39', '+61'];

/// Turns "+972" + "052-123 4567" into "+972521234567". Returns null if invalid.
String? toE164(String code, String number) {
  var n = number.replaceAll(RegExp(r'[^0-9+]'), '');
  if (n.startsWith('+')) {
    return RegExp(r'^\+[1-9][0-9]{7,14}$').hasMatch(n) ? n : null;
  }
  n = n.replaceFirst(RegExp(r'^0+'), '');
  final full = '$code$n';
  return RegExp(r'^\+[1-9][0-9]{7,14}$').hasMatch(full) ? full : null;
}

/// Country code + phone number. Always left-to-right.
class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.code, required this.number, required this.onCodeChanged});
  final String code;
  final TextEditingController number;
  final ValueChanged<String> onCodeChanged;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 112,
          child: DropdownButtonFormField<String>(
            initialValue: code,
            decoration: InputDecoration(labelText: t.countryCode),
            items: [for (final c in _codes) DropdownMenuItem(value: c, child: Text(c))],
            onChanged: (v) => onCodeChanged(v ?? code),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            controller: number,
            keyboardType: TextInputType.phone,
            autofillHints: const [AutofillHints.telephoneNumberNational],
            decoration: InputDecoration(labelText: t.phone, helperText: t.phoneHint),
          ),
        ),
      ]),
    );
  }
}
