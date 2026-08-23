import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../widgets/connect_button.dart';
import '../widgets/connect_text_field.dart';
import '../widgets/connect_wordmark.dart';
import 'root_shell.dart';
import 'signup_screen.dart';

/// Public-facing Login screen. Carries the Connect wordmark since
/// this is one of the screens a person sees before they're
/// authenticated into the app.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    // TODO: replace with real auth (e.g. FirebaseAuth.instance.signIn...).
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const RootShell()));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeroAvatars(colors: colors),
              const SizedBox(height: 20),
              const ConnectWordmark(fontSize: 28),
              const SizedBox(height: 10),
              Text(
                'Find useful people, services and opportunities near you.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              ConnectTextField(
                label: 'Phone or email',
                hint: 'e.g. 6 7X XX XX XX',
                controller: _identifierController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 18),
              ConnectTextField(
                label: 'Password',
                hint: 'Enter your password',
                controller: _passwordController,
                obscureText: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: const Text('Forgot password?'),
                ),
              ),
              const SizedBox(height: 12),
              ConnectButton(
                label: 'Log in',
                onPressed: _handleLogin,
                loading: _loading,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 22),
                child: Row(
                  children: [
                    Expanded(child: Divider(color: colors.borderDefault)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'or',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textTertiary,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: colors.borderDefault)),
                  ],
                ),
              ),
              ConnectButton(
                label: 'Continue with phone number',
                onPressed: _handleLogin,
                variant: ConnectButtonVariant.secondary,
                icon: Icons.call_rounded,
              ),
              const SizedBox(height: 26),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'New to Connect? ',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.textSecondary,
                        fontSize: 13.5,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const SignupScreen()),
                      ),
                      child: Text(
                        'Create an account',
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.brandPrimary,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroAvatars extends StatelessWidget {
  const _HeroAvatars({required this.colors});

  final ConnectColors colors;

  static const _images = [
    'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=100&h=100&fit=crop&q=80',
    'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=100&h=100&fit=crop&q=80',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Stack(
        children: List.generate(_images.length, (i) {
          return Positioned(
            left: i * 32.0,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.bgPrimary, width: 3),
                image: DecorationImage(
                  image: NetworkImage(_images[i]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
