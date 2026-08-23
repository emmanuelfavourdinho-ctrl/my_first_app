import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';

/// Compact verification badge. Trust is a first-class visual concept
/// in Connect — keep this consistent everywhere a provider can be
/// verified, and never let it multiply into visual clutter.
class ConnectVerifiedBadge extends StatelessWidget {
  const ConnectVerifiedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.only(left: 6, right: 8, top: 3, bottom: 3),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: ConnectRadius.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_rounded, size: 12, color: colors.accent),
          const SizedBox(width: 3),
          Text(
            'Verified',
            style: textTheme.labelSmall?.copyWith(
              color: colors.accent,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
