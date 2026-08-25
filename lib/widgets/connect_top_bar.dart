import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import 'connect_wordmark.dart';

/// The application shell's persistent top brand area: hamburger menu
/// (opens the drawer) + the CONNECT wordmark, top-left, with optional
/// contextual actions (notifications, avatar) top-right.
///
/// This is shell-level chrome — individual screens should never invent
/// their own logo placement. Screens with a genuinely different header
/// treatment (e.g. Provider Profile's immersive cover) opt out of this
/// bar entirely rather than stacking two headers.
class ConnectTopBar extends StatelessWidget implements PreferredSizeWidget {
  const ConnectTopBar({
    super.key,
    required this.onMenuTap,
    this.onNotificationsTap,
    this.avatarUrl,
    this.onAvatarTap,
  });

  final VoidCallback onMenuTap;
  final VoidCallback? onNotificationsTap;
  final String? avatarUrl;
  final VoidCallback? onAvatarTap;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    return Container(
      height: preferredSize.height,
      color: colors.background,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onMenuTap,
            icon: Icon(Icons.menu_rounded, color: colors.textPrimary),
            tooltip: 'Menu',
          ),
          const SizedBox(width: 2),
          const ConnectWordmark(fontSize: 22),
          const Spacer(),
          IconButton(
            onPressed: onNotificationsTap,
            icon: Icon(Icons.notifications_none_rounded, color: colors.textPrimary),
            tooltip: 'Notifications',
          ),
          GestureDetector(
            onTap: onAvatarTap,
            child: Padding(
              padding: const EdgeInsets.only(right: 8, left: 2),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: colors.mint,
                backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                child: avatarUrl == null ? Icon(Icons.person_rounded, size: 18, color: colors.primaryDark) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
