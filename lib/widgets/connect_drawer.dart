import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/connect_colors.dart';
import 'connect_wordmark.dart';

/// Connect's secondary navigation. Does NOT replace bottom navigation
/// — bottom nav handles the frequent destinations (Home, Explore,
/// Opportunities, Connections, Profile); this drawer handles
/// everything else.
///
/// Most items here are stubs (no screens built for them yet) and show
/// a "coming soon" snackbar — only Profile, Connections, and Log out
/// are wired to real navigation/actions, since those already exist.
class ConnectDrawer extends StatelessWidget {
  const ConnectDrawer({
    super.key,
    required this.onNavigateToTab,
  });

  /// Called with a bottom-nav tab index to jump to (and closes the
  /// drawer) — used by items that map onto an existing tab, like
  /// Profile or Connections.
  final ValueChanged<int> onNavigateToTab;

  static const _profileTabIndex = 4;
  static const _connectionsTabIndex = 3;

  void _comingSoon(BuildContext context, String label) {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label — coming soon')),
    );
  }

  void _goToTab(BuildContext context, int index) {
    Navigator.of(context).pop();
    onNavigateToTab(index);
  }

  Future<void> _logOut(BuildContext context) async {
    Navigator.of(context).pop();
    await AuthService().signOut();
    // AuthGate reacts to the auth-state change and swaps to Login
    // automatically — no manual navigation needed here.
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    return Drawer(
      backgroundColor: colors.surface,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: ConnectWordmark(fontSize: 24),
            ),
            Divider(color: colors.divider, height: 1),

            _Section(
              title: 'Your Connect',
              children: [
                _DrawerItem(icon: Icons.bookmark_border_rounded, label: 'Saved', onTap: () => _comingSoon(context, 'Saved')),
                _DrawerItem(icon: Icons.build_outlined, label: 'My Services', onTap: () => _comingSoon(context, 'My Services')),
                _DrawerItem(icon: Icons.article_outlined, label: 'My Posts', onTap: () => _comingSoon(context, 'My Posts')),
                _DrawerItem(icon: Icons.work_outline_rounded, label: 'My Opportunities', onTap: () => _comingSoon(context, 'My Opportunities')),
                _DrawerItem(icon: Icons.people_alt_outlined, label: 'Connections', onTap: () => _goToTab(context, _connectionsTabIndex)),
                _DrawerItem(icon: Icons.star_border_rounded, label: 'Reviews', onTap: () => _comingSoon(context, 'Reviews')),
                _DrawerItem(icon: Icons.notifications_none_rounded, label: 'Notifications', onTap: () => _comingSoon(context, 'Notifications')),
              ],
            ),

            _Section(
              title: 'Discover',
              children: [
                _DrawerItem(icon: Icons.build_outlined, label: 'Services', onTap: () => _comingSoon(context, 'Services')),
                _DrawerItem(icon: Icons.work_outline_rounded, label: 'Jobs', onTap: () => _comingSoon(context, 'Jobs')),
                _DrawerItem(icon: Icons.school_outlined, label: 'Internships', onTap: () => _comingSoon(context, 'Internships')),
                _DrawerItem(icon: Icons.groups_outlined, label: 'People', onTap: () => _goToTab(context, 1)),
                _DrawerItem(icon: Icons.grid_view_rounded, label: 'Categories', onTap: () => _comingSoon(context, 'Categories')),
              ],
            ),

            _Section(
              title: 'Account',
              children: [
                _DrawerItem(icon: Icons.person_outline_rounded, label: 'Profile', onTap: () => _goToTab(context, _profileTabIndex)),
                _DrawerItem(icon: Icons.verified_outlined, label: 'Verification', onTap: () => _comingSoon(context, 'Verification')),
                _DrawerItem(icon: Icons.settings_outlined, label: 'Settings', onTap: () => _comingSoon(context, 'Settings')),
                _DrawerItem(icon: Icons.privacy_tip_outlined, label: 'Privacy', onTap: () => _comingSoon(context, 'Privacy')),
              ],
            ),

            _Section(
              title: 'Support',
              children: [
                _DrawerItem(icon: Icons.help_outline_rounded, label: 'Help & FAQ', onTap: () => _comingSoon(context, 'Help & FAQ')),
                _DrawerItem(icon: Icons.info_outline_rounded, label: 'About Connect', onTap: () => _comingSoon(context, 'About Connect')),
                _DrawerItem(icon: Icons.mail_outline_rounded, label: 'Contact', onTap: () => _comingSoon(context, 'Contact')),
                _DrawerItem(icon: Icons.flag_outlined, label: 'Report a Problem', onTap: () => _comingSoon(context, 'Report a Problem')),
              ],
            ),

            _Section(
              title: 'System',
              children: [
                _DrawerItem(
                  icon: Icons.logout_rounded,
                  label: 'Log Out',
                  destructive: true,
                  onTap: () => _logOut(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
          child: Text(
            title.toUpperCase(),
            style: textTheme.labelSmall?.copyWith(color: colors.textTertiary, letterSpacing: 0.6),
          ),
        ),
        ...children,
      ],
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final color = destructive ? colors.error : colors.textPrimary;

    return ListTile(
      leading: Icon(icon, size: 20, color: destructive ? colors.error : colors.textSecondary),
      title: Text(label, style: textTheme.bodyMedium?.copyWith(color: color)),
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      minLeadingWidth: 24,
    );
  }
}
