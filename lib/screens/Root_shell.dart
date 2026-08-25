import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../widgets/connect_bottom_nav.dart';
import '../widgets/connect_drawer.dart';
import '../widgets/connect_top_bar.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'provider_profile_screen.dart';

/// Application shell: TOP BRAND AREA + CONTENT AREA + BOTTOM
/// NAVIGATION, plus a drawer for secondary functionality. Uses
/// [IndexedStack] so switching tabs preserves each tab's scroll
/// position and state.
///
/// The Profile tab supplies its own immersive header (cover photo,
/// avatar, actions) via [ProviderProfileScreen] — showing the shell's
/// generic top bar on top of that would stack two headers, so it's
/// hidden for that tab only.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  static const _profileTabIndex = 4;

  int _index = 0;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  void _goToExplore() => setState(() => _index = 1);
  void _goToTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    final screens = [
      HomeScreen(onSearchTap: _goToExplore),
      const ExploreScreen(),
      const _PlaceholderScreen(
        icon: Icons.work_outline_rounded,
        title: 'Opportunities',
        message: 'Saved and applied opportunities will appear here.',
      ),
      const _PlaceholderScreen(
        icon: Icons.people_alt_outlined,
        title: 'Connections',
        message: 'People you\'ve connected with will appear here.',
      ),
      // uid is always non-null here — RootShell only renders once
      // AuthGate has confirmed a signed-in user.
      ProviderProfileScreen(uid: uid!, isMe: true),
    ];

    final showTopBar = _index != _profileTabIndex;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: colors.background,
      drawer: ConnectDrawer(onNavigateToTab: _goToTab),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            if (showTopBar)
              ConnectTopBar(
                onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
                onNotificationsTap: () {},
                onAvatarTap: () => _goToTab(_profileTabIndex),
              ),
            Expanded(child: IndexedStack(index: _index, children: screens)),
          ],
        ),
      ),
      bottomNavigationBar: ConnectBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          ConnectNavItem(icon: Icons.home_rounded, label: 'Home'),
          ConnectNavItem(icon: Icons.explore_rounded, label: 'Explore'),
          ConnectNavItem(icon: Icons.work_outline_rounded, label: 'Opportunities'),
          ConnectNavItem(icon: Icons.people_alt_outlined, label: 'Connections'),
          ConnectNavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
        ],
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.icon, required this.title, required this.message});

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: colors.mintSurface, shape: BoxShape.circle),
              child: Icon(icon, size: 26, color: colors.primary),
            ),
            const SizedBox(height: 16),
            Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
