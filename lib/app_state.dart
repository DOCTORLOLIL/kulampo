import 'package:flutter/material.dart';

/// App-wide language choice. null = follow phone language.
final ValueNotifier<Locale?> appLocale = ValueNotifier<Locale?>(null);
