import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import 'connect_button.dart';

/// Standard empty state: icon, what happened, what to do next, and
/// an optional recovery action. Every feature needs an intentional
/// one of these — never just "Nothing here."
class ConnectEmptyState extends StatelessWidget {
  const ConnectEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: colors.brandPrimarySubtle,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: colors.brandPrimary, size: 26),
          ),
          const SizedBox(height: 16),
          Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(
            message,
            style: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
            textAlign: TextAlign.center,
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: 20),
            ConnectButton(
              label: actionLabel!,
              onPressed: onAction,
              expand: false,
              variant: ConnectButtonVariant.secondary,
            ),
          ],
        ],
      ),
    );
  }
}
