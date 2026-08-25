import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// The Connect wordmark — the brand's default anchor, top-left, on
/// every authenticated screen (via the app shell's top bar). Uses a
/// dedicated editorial italic face (Playfair Display Italic) reserved
/// ONLY for this wordmark — never for body copy or headings — so it
/// reads as a confident, premium brand mark rather than a generic bold
/// sans-serif label.
class ConnectWordmark extends StatelessWidget {
  const ConnectWordmark({super.key, this.fontSize = 24, this.color});

  final double fontSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final base = color ?? colors.textPrimary;

    return Text(
      'Connect',
      style: TextStyle(
        fontFamily: 'PlayfairDisplayItalic',
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: base,
        letterSpacing: 0.2,
        height: 1,
      ),
    );
  }
}
