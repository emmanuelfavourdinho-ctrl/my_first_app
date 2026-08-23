import 'package:flutter/material.dart';

import '../models/opportunity_model.dart';
import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';

/// Large brand-colored "feature" treatment for the single most
/// important opportunity on screen. Use at most one per section —
/// this is a spotlight, not a repeatable card style.
class ConnectFeatureOpportunityCard extends StatelessWidget {
  const ConnectFeatureOpportunityCard({
    super.key,
    required this.opportunity,
    this.onTap,
  });

  final OpportunityModel opportunity;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: colors.brandPrimary,
          borderRadius: ConnectRadius.lgRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${opportunity.type.toUpperCase()} · ${opportunity.organization}',
              style: textTheme.labelSmall?.copyWith(
                color: colors.brandPrimarySoft,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              opportunity.title,
              style: textTheme.headlineSmall?.copyWith(
                color: colors.textInverse,
                fontSize: 19,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: colors.textInverse.withOpacity(0.8),
                ),
                const SizedBox(width: 4),
                Text(
                  opportunity.location,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textInverse.withOpacity(0.8),
                    fontSize: 12.5,
                  ),
                ),
                if (opportunity.deadline != null) ...[
                  const SizedBox(width: 14),
                  Icon(
                    Icons.event_rounded,
                    size: 13,
                    color: colors.textInverse.withOpacity(0.8),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Apply by ${opportunity.deadline}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.textInverse.withOpacity(0.8),
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact row treatment for opportunities beyond the single
/// featured one — keeps the "Opportunities" section from becoming a
/// flat, boring job-board list per the Design Bible.
class ConnectOpportunityRow extends StatelessWidget {
  const ConnectOpportunityRow({
    super.key,
    required this.opportunity,
    this.onTap,
  });

  final OpportunityModel opportunity;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: colors.surfacePrimary,
          borderRadius: ConnectRadius.lgRadius,
          border: Border.all(color: colors.borderSubtle),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(opportunity.title, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${opportunity.organization} · ${opportunity.location}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colors.brandPrimarySubtle,
                borderRadius: ConnectRadius.smRadius,
              ),
              child: Text(
                opportunity.type,
                style: textTheme.labelSmall?.copyWith(
                  color: colors.brandPrimary,
                  fontSize: 10.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
