import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/auth_gate.dart';
import 'theme/connect_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ConnectApp());
}

/// Root widget for the Connect app.
///
/// Wires up the Connect design system (see `theme/`) as the app's
/// Material theme, in both light and dark mode, and starts the user
/// at [AuthGate], which shows Login, profile setup, or the signed-in
/// app shell depending on Firebase auth state.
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
