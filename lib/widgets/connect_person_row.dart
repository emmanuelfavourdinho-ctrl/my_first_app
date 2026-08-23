import 'package:flutter/material.dart';

import '../models/provider_model.dart';
import '../theme/connect_colors.dart';
import 'connect_avatar.dart';
import 'connect_badge.dart';
import 'connect_rating.dart';

/// Compact row for a person — used in search results, "People you may
/// need", and anywhere density matters more than imagery.
class ConnectPersonRow extends StatelessWidget {
  const ConnectPersonRow({
    super.key,
    required this.provider,
    this.onTap,
    this.showMetaLine = true,
  });

  final ProviderModel provider;
  final VoidCallback? onTap;
  final bool showMetaLine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            ConnectAvatar(
              imageUrl: provider.imageUrl,
              size: 48,
              availableNow: provider.availableNow,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          provider.name,
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (provider.verified) ...[
                        const SizedBox(width: 6),
                        const ConnectVerifiedBadge(),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${provider.profession} · ${provider.jobsCompleted} jobs completed',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (showMetaLine) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ConnectRating(value: provider.rating),
                        const SizedBox(width: 10),
                        Text(
                          '${provider.distanceKm.toStringAsFixed(1)} km${provider.availableNow ? ' · Available now' : ''}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textTertiary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: colors.textTertiary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
