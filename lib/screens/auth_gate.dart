import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/connect_colors.dart';
import 'login_screen.dart';
import 'root_shell.dart';

/// Sits at the app root. Listens to [AuthService.authStateChanges] and
/// shows [RootShell] when signed in, [LoginScreen] otherwise.
///
/// Screens should never manually navigate to [RootShell] after a
/// successful login/signup — just call [AuthService.login] /
/// [AuthService.signUp] and this widget reacts automatically, from
/// any screen, including after sign-out.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;

    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: colors.bgPrimary,
            body: Center(
              child: CircularProgressIndicator(color: colors.brandPrimary),
            ),
          );
        }

        if (snapshot.hasData) {
          return const RootShell();
        }

        return const LoginScreen();
      },
    );
  }
}
