import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// Standard section header used across Home/Explore-style screens:
/// a title on the left, an optional "See all" action on the right.
class ConnectSectionHeader extends StatelessWidget {
  const ConnectSectionHeader({super.key, required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: textTheme.titleLarge),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Text(
                'See all',
                style: textTheme.labelMedium?.copyWith(
                  color: colors.brandPrimary,
                  fontSize: 12.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
