import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/connect_user_profile.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../theme/connect_colors.dart';
import 'edit_profile_screen.dart';
import 'login_screen.dart';
import 'root_shell.dart';

/// Sits at the app root. Two gates, in order:
///
/// 1. Firebase auth state — signed out shows [LoginScreen].
/// 2. Once signed in, profile completeness — if the user hasn't
///    filled in their details yet ([ConnectUserProfile.profileComplete]
///    is false), shows [EditProfileScreen] in onboarding mode instead
///    of the app. Saving there flips the flag, and this widget swaps
///    to [RootShell] automatically — no manual navigation needed
///    anywhere in the auth/onboarding flow.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return _Loading(colors: colors);
        }

        final user = authSnapshot.data;
        if (user == null) {
          return const LoginScreen();
        }

        return StreamBuilder<ConnectUserProfile?>(
          stream: ProfileService().watchProfile(user.uid),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return _Loading(colors: colors);
            }

            final profile = profileSnapshot.data;
            if (profile == null || !profile.profileComplete) {
              return EditProfileScreen(uid: user.uid, profile: profile, isOnboarding: true);
            }

            return const RootShell();
          },
        );
      },
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading({required this.colors});
  final ConnectColors colors;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.background,
      body: Center(child: CircularProgressIndicator(color: colors.primary)),
    );
  }
}
