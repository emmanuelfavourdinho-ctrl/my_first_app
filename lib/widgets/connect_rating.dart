import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// A single star + numeric rating — Connect never uses 5 separate
/// star icons in list contexts; the number carries the precision.
class ConnectRating extends StatelessWidget {
  const ConnectRating({super.key, required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 14, color: colors.accent),
        const SizedBox(width: 3),
        Text(
          value.toStringAsFixed(1),
          style: textTheme.labelMedium?.copyWith(
            color: colors.textPrimary,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }
}
