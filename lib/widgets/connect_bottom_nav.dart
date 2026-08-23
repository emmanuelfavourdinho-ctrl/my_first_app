import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

class ConnectNavItem {
  const ConnectNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Connect's bottom navigation — deliberately custom rather than a
/// default [BottomNavigationBar], per the Design Bible: minimal,
/// flat, no elevation glow, small consistent icons + labels.
class ConnectBottomNav extends StatelessWidget {
  const ConnectBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<ConnectNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.only(
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
        left: 6,
        right: 6,
      ),
      decoration: BoxDecoration(
        color: colors.surfacePrimary,
        border: Border(top: BorderSide(color: colors.borderSubtle)),
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final selected = i == currentIndex;
          final item = items[i];
          final color = selected ? colors.brandPrimary : colors.textTertiary;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.icon, size: 22, color: color),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: textTheme.labelSmall?.copyWith(
                      color: color,
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
