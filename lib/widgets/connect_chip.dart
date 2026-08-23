import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';

/// A pill-shaped chip for filters and categories — the one place in
/// Connect where a full pill radius is appropriate.
class ConnectChip extends StatelessWidget {
  const ConnectChip({
    super.key,
    required this.label,
    this.icon,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final bg = selected ? colors.brandPrimary : colors.surfacePrimary;
    final fg = selected ? colors.textInverse : colors.textSecondary;
    final borderColor = selected ? colors.brandPrimary : colors.borderDefault;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: ConnectRadius.pillRadius,
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: textTheme.labelLarge?.copyWith(color: fg, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
