import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_bottom_nav.dart';
import '../widgets/connect_button.dart';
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
      const _ProfileScreen(),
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

/// Profile tab — minimal for now, but wired to real sign-out.
/// AuthGate will react to the auth-state change and swap back to
/// LoginScreen automatically once signed out.
class _ProfileScreen extends StatefulWidget {
  const _ProfileScreen();

  @override
  State<_ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<_ProfileScreen> {
  final _authService = AuthService();
  bool _signingOut = false;

  Future<void> _handleSignOut() async {
    setState(() => _signingOut = true);
    try {
      await _authService.signOut();
      // No manual navigation — AuthGate swaps to LoginScreen automatically.
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final user = _authService.currentUser;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(title: const Text('Profile'), centerTitle: false),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colors.brandPrimarySubtle,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_rounded,
                color: colors.brandPrimary,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),
            Text(user?.email ?? 'Signed in', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Manage your Connect identity and settings.',
              style: textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const Spacer(),
            ConnectButton(
              label: 'Log out',
              onPressed: _handleSignOut,
              loading: _signingOut,
              variant: ConnectButtonVariant.destructive,
            ),
          ],
        ),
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
