import 'package:flutter/material.dart';
import 'package:my_first_app/screens/auth_gate.dart';

import 'screens/login_screen.dart';
import 'theme/connect_theme.dart';

void main() {
  runApp(const ConnectApp());
}

/// Root widget for the Connect app.
///
/// Wires up the Connect design system (see `theme/`) as the app's
/// Material theme, in both light and dark mode, and starts the user
/// on the Login screen.
class ConnectApp extends StatelessWidget {
  const ConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Connect',
      debugShowCheckedModeBanner: false,
      theme: ConnectTheme.light(),
      darkTheme: ConnectTheme.dark(),
      themeMode: ThemeMode.system,
      home: const AuthGate(),
    );
  }
}
