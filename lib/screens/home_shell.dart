import 'dart:async';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../data/notifications.dart';
import '../widgets/get_app.dart';

import '../l10n/app_localizations.dart';
import 'discover_screen.dart';
import 'events_screen.dart';
import 'home_tab.dart';
import 'inbox_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';

/// Main app frame with the bottom menu. Tabs are placeholders until later stages.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.profile, required this.onProfileChanged, this.canSwitchToArtist = false});
  final bool canSwitchToArtist;
  final Map<String, dynamic> profile;
  final VoidCallback onProfileChanged;
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;
  int _unread = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _refreshUnread();
    _timer = Timer.periodic(const Duration(seconds: 60), (_) => _refreshUnread());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _refreshUnread() async {
    try {
      final c = await unreadCount();
      if (mounted) setState(() => _unread = c);
    } catch (_) {}
  }

  Future<void> _openNotifications() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()));
    _refreshUnread();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final titles = [t.navHome, t.navDiscover, t.navEvents, t.navMessages, t.navProfile];
    final Widget body = switch (_tab) {
      0 => HomeTab(onDiscover: () => setState(() => _tab = 1)),
      1 => const DiscoverScreen(),
      2 => const EventsScreen(),
      3 => const InboxScreen(),
      4 => ProfileScreen(profile: widget.profile, onChanged: widget.onProfileChanged),
      _ => Center(child: Text(t.comingSoon, style: Theme.of(context).textTheme.titleLarge)),
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: [
          const GetAppButton(),
          if (widget.canSwitchToArtist)
            IconButton(
              tooltip: t.artistMode,
              icon: const Icon(Icons.mic_none),
              onPressed: () => artistMode.value = true,
            ),
          IconButton(
            tooltip: t.notifications,
            onPressed: _openNotifications,
            icon: Badge(
              isLabelVisible: _unread > 0,
              label: Text(_unread > 99 ? '99+' : '$_unread'),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: t.navHome),
          NavigationDestination(icon: const Icon(Icons.search), label: t.navDiscover),
          NavigationDestination(icon: const Icon(Icons.event_outlined), selectedIcon: const Icon(Icons.event), label: t.navEvents),
          NavigationDestination(icon: const Icon(Icons.chat_bubble_outline), selectedIcon: const Icon(Icons.chat_bubble), label: t.navMessages),
          NavigationDestination(icon: const Icon(Icons.person_outline), selectedIcon: const Icon(Icons.person), label: t.navProfile),
        ],
      ),
    );
  }
}
