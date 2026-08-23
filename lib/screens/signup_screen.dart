import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../widgets/connect_button.dart';
import '../widgets/connect_text_field.dart';
import '../widgets/connect_wordmark.dart';
import 'root_shell.dart';

/// Public-facing Sign up screen. Carries the Connect wordmark, same
/// as Login — this is a screen a person sees before they're
/// authenticated into the app.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    // TODO: replace with real auth (e.g. FirebaseAuth.instance.createUser...).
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
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(Icons.arrow_back_rounded, color: colors.textPrimary),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 20),
              const ConnectWordmark(fontSize: 26),
              const SizedBox(height: 10),
              Text(
                'Create your account to start discovering people, services and opportunities near you.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 30),
              ConnectTextField(
                label: 'Full name',
                hint: 'e.g. Ayuk Divine',
                controller: _nameController,
              ),
              const SizedBox(height: 18),
              ConnectTextField(
                label: 'Phone or email',
                hint: 'e.g. 6 7X XX XX XX',
                controller: _identifierController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 18),
              ConnectTextField(
                label: 'Password',
                hint: 'Create a password',
                controller: _passwordController,
                obscureText: true,
              ),
              const SizedBox(height: 22),
              Text(
                'By creating an account, you agree to Connect\'s Terms of Service and Privacy Policy.',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.textTertiary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 18),
              ConnectButton(
                label: 'Create account',
                onPressed: _handleSignup,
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
                onPressed: _handleSignup,
                variant: ConnectButtonVariant.secondary,
                icon: Icons.call_rounded,
              ),
              const SizedBox(height: 26),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.textSecondary,
                        fontSize: 13.5,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).maybePop(),
                      child: Text(
                        'Log in',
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
