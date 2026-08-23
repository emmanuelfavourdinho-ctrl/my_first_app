import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';

/// Connect's search field. Set [readOnly] + [onTap] to use it as a
/// navigation trigger (e.g. Home's search bar opening full Explore),
/// or provide a [controller] for live search.
class ConnectSearchField extends StatelessWidget {
  const ConnectSearchField({
    super.key,
    this.hint = 'Search people, services, opportunities',
    this.controller,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
  });

  final String hint;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: colors.surfaceSecondary,
        borderRadius: ConnectRadius.mdRadius,
        border: Border.all(color: colors.borderDefault),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: colors.textTertiary),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onTap: onTap,
              readOnly: readOnly,
              autofocus: autofocus,
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 14.5,
                color: colors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: textTheme.bodyMedium?.copyWith(
                  color: colors.textTertiary,
                ),
                border: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
