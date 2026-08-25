import 'package:flutter/material.dart';

import '../models/connect_user_profile.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_badge.dart';
import '../widgets/connect_button.dart';
import '../widgets/connect_chip.dart';
import '../widgets/connect_empty_state.dart';
import '../widgets/connect_rating.dart';
import '../widgets/connect_skeleton.dart';
import 'edit_profile_screen.dart';

/// Flagship screen — "should feel trustworthy and human" per the
/// Design Bible. Reads a real profile from Firestore via
/// [ProfileService.watchProfile]; no hardcoded data.
///
/// [isMe] controls the primary action: "Edit profile" for your own
/// profile, "Connect" for someone else's (chat isn't built yet, so
/// that action is a stub for now).
class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key, required this.uid, this.isMe = false});

  final String uid;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    return Scaffold(
      backgroundColor: colors.background,
      body: StreamBuilder<ConnectUserProfile?>(
        stream: ProfileService().watchProfile(uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const _ProfileLoadingSkeleton();
          }

          final profile = snapshot.data;
          if (profile == null) {
            return SafeArea(
              child: Column(
                children: [
                  _BackBar(isMe: isMe),
                  Expanded(
                    child: ConnectEmptyState(
                      icon: Icons.person_off_rounded,
                      title: 'Profile not found',
                      message: "This profile doesn't exist or was removed.",
                    ),
                  ),
                ],
              ),
            );
          }

          return _ProfileContent(profile: profile, isMe: isMe);
        },
      ),
    );
  }
}

class _BackBar extends StatelessWidget {
  const _BackBar({required this.isMe});
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    if (isMe) return const SizedBox(height: 8);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
      child: IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: Icon(Icons.arrow_back_rounded, color: colors.textPrimary),
      ),
    );
  }
}

class _ProfileLoadingSkeleton extends StatelessWidget {
  const _ProfileLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConnectSkeleton(width: double.infinity, height: 140, borderRadius: 20),
            SizedBox(height: 16),
            ConnectSkeleton(width: 160, height: 20),
            SizedBox(height: 8),
            ConnectSkeleton(width: 100, height: 14),
            SizedBox(height: 24),
            ConnectSkeleton(width: double.infinity, height: 44, borderRadius: 14),
          ],
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.profile, required this.isMe});

  final ConnectUserProfile profile;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final hasBio = (profile.bio?.trim().isNotEmpty ?? false);
    final hasSkills = profile.skills.isNotEmpty;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _Header(profile: profile, isMe: isMe)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                if (hasBio)
                  Text(profile.bio!, style: textTheme.bodyMedium?.copyWith(color: colors.textSecondary))
                else
                  _InlineEmpty(
                    text: isMe ? "You haven't added a bio yet." : 'No bio yet.',
                    actionLabel: isMe ? 'Add bio' : null,
                    onAction: isMe ? () => _openEdit(context) : null,
                  ),

                const SizedBox(height: 28),
                Text('Services', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                if (hasSkills)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: profile.skills.map((s) => ConnectChip(label: s)).toList(),
                  )
                else
                  _InlineEmpty(
                    text: isMe ? "You haven't listed any services yet." : 'No services listed yet.',
                    actionLabel: isMe ? 'Add services' : null,
                    onAction: isMe ? () => _openEdit(context) : null,
                  ),

                const SizedBox(height: 28),
                Text('Reviews', style: textTheme.titleLarge),
                const SizedBox(height: 4),
                ConnectEmptyState(
                  icon: Icons.star_border_rounded,
                  title: 'No reviews yet',
                  message: isMe
                      ? 'Reviews from people you work with will show up here.'
                      : 'This person hasn\'t received any reviews yet.',
                ),

                const SizedBox(height: 8),
                Text('Work history', style: textTheme.titleLarge),
                const SizedBox(height: 4),
                ConnectEmptyState(
                  icon: Icons.work_outline_rounded,
                  title: 'No completed jobs yet',
                  message: isMe
                      ? 'Jobs you complete through Connect will appear here.'
                      : "This person hasn't completed any jobs through Connect yet.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openEdit(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EditProfileScreen(uid: profile.uid, profile: profile)),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.profile, required this.isMe});

  final ConnectUserProfile profile;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          // Cover — a flat brand-colored block stands in for a real
          // cover photo until profile media upload exists.
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 128,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
              ),
              Positioned(
                top: 4,
                left: 4,
                child: _BackBar(isMe: isMe),
              ),
              if (isMe)
                Positioned(
                  top: 4,
                  right: 8,
                  child: IconButton(
                    onPressed: () => AuthService().signOut(),
                    icon: const Icon(Icons.logout_rounded, color: Colors.white),
                    tooltip: 'Log out',
                  ),
                ),
              Positioned(
                bottom: -38,
                left: 20,
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.mint,
                    border: Border.all(color: colors.background, width: 4),
                    image: profile.photoUrl != null
                        ? DecorationImage(image: NetworkImage(profile.photoUrl!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: profile.photoUrl == null
                      ? Icon(Icons.person_rounded, size: 36, color: colors.primary)
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 46),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(child: Text(profile.name, style: textTheme.headlineSmall)),
                    if (profile.verified) ...[
                      const SizedBox(width: 8),
                      const ConnectVerifiedBadge(),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  (profile.profession?.trim().isNotEmpty ?? false) ? profile.profession! : 'Connect member',
                  style: textTheme.bodyLarge?.copyWith(color: colors.textSecondary),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    ConnectRating(value: profile.rating),
                    const SizedBox(width: 14),
                    Icon(Icons.check_circle_outline_rounded, size: 14, color: colors.textTertiary),
                    const SizedBox(width: 4),
                    Text('${profile.jobsCompleted} jobs completed',
                        style: textTheme.bodySmall?.copyWith(color: colors.textTertiary, fontSize: 12)),
                  ],
                ),
                if (profile.location != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded, size: 14, color: colors.primary),
                      const SizedBox(width: 4),
                      Text(profile.location!, style: textTheme.bodySmall?.copyWith(color: colors.textSecondary)),
                      if (profile.availableNow) ...[
                        const SizedBox(width: 10),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(color: colors.success, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 4),
                        Text('Available now',
                            style: textTheme.bodySmall?.copyWith(color: colors.success, fontSize: 12)),
                      ],
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                isMe
                    ? ConnectButton(
                        label: 'Edit profile',
                        expand: false,
                        variant: ConnectButtonVariant.secondary,
                        icon: Icons.edit_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => EditProfileScreen(uid: profile.uid, profile: profile)),
                        ),
                      )
                    : ConnectButton(
                        label: 'Connect',
                        expand: false,
                        icon: Icons.chat_bubble_outline_rounded,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Chat is coming soon.')),
                          );
                        },
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineEmpty extends StatelessWidget {
  const _InlineEmpty({required this.text, this.actionLabel, this.onAction});

  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(child: Text(text, style: textTheme.bodyMedium?.copyWith(color: colors.textTertiary))),
        if (actionLabel != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}
