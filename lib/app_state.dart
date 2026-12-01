import 'package:flutter/material.dart';

/// App-wide language choice. null = follow phone language.
final ValueNotifier<Locale?> appLocale = ValueNotifier<Locale?>(null);

/// true = artist tools menu, false = fan menu. Only matters for artists / team members.
final ValueNotifier<bool> artistMode = ValueNotifier<bool>(true);

/// The artist page currently managed (own page or a team page).
final ValueNotifier<String?> currentArtistId = ValueNotifier<String?>(null);

/// Where the QR code points (store links will be added here at launch).
const appDownloadUrl = 'https://kulampo.biz/download/kulampo.apk';

/// Lets code outside widgets (push taps) open screens.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
