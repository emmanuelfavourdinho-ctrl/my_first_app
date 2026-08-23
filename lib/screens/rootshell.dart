import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../widgets/connect_bottom_nav.dart';
import 'explore_screen.dart';
import 'home_screen.dart';

/// Hosts the 5-tab bottom navigation (Home, Explore, Opportunities,
/// Connect, Profile) once the user is signed in. Uses [IndexedStack]
/// so switching tabs preserves each tab's scroll position and state.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  void _goToExplore() => setState(() => _index = 1);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    final screens = [
      HomeScreen(onSearchTap: _goToExplore),
      const ExploreScreen(),
      const _PlaceholderScreen(
        icon: Icons.work_outline_rounded,
        title: 'Opportunities',
        message: 'Saved and applied opportunities will appear here.',
      ),
      const _PlaceholderScreen(
        icon: Icons.chat_bubble_outline_rounded,
        title: 'Connect',
        message: 'Your conversations will appear here.',
      ),
      const _PlaceholderScreen(
        icon: Icons.person_outline_rounded,
        title: 'Profile',
        message: 'Manage your Connect identity and settings.',
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _index, children: screens),
      ),
      bottomNavigationBar: ConnectBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          ConnectNavItem(icon: Icons.home_rounded, label: 'Home'),
          ConnectNavItem(icon: Icons.explore_rounded, label: 'Explore'),
          ConnectNavItem(
            icon: Icons.work_outline_rounded,
            label: 'Opportunities',
          ),
          ConnectNavItem(
            icon: Icons.chat_bubble_outline_rounded,
            label: 'Connect',
          ),
          ConnectNavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
        ],
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(title: Text(title), centerTitle: false),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: colors.textTertiary),
              const SizedBox(height: 14),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
