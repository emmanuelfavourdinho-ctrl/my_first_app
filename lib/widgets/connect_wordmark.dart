import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// The Connect wordmark — used on Login/Sign up and anywhere the brand
/// needs to appear without a full app bar (per the Design Bible's
/// requirement that "Connect" is visible across public-facing screens).
class ConnectWordmark extends StatelessWidget {
  const ConnectWordmark({super.key, this.fontSize = 22, this.color});

  final double fontSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final base = color ?? colors.textPrimary;

    return RichText(
      text: TextSpan(
        style: textTheme.displayMedium?.copyWith(
          fontSize: fontSize,
          color: base,
        ),
        children: [
          const TextSpan(text: 'Connect'),
          TextSpan(
            text: '.',
            style: TextStyle(color: colors.brandPrimary),
          ),
        ],
      ),
    );
  }
}
