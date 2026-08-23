import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// A labeled text field following Connect's input styling.
/// Wraps [TextField] rather than [TextFormField] — use a
/// [Form] + validators around it where validation is needed.
class ConnectTextField extends StatelessWidget {
  const ConnectTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.suffix,
  });

  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: textTheme.labelMedium),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: textTheme.bodyLarge?.copyWith(
            fontSize: 15,
            color: colors.textPrimary,
          ),
          decoration: InputDecoration(hintText: hint, suffixIcon: suffix),
        ),
      ],
    );
  }
}
