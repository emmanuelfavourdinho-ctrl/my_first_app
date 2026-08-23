import 'package:flutter/material.dart';

import '../models/provider_model.dart';
import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';
import 'connect_rating.dart';

/// Vertical provider card for horizontal discovery rails
/// (e.g. Home's "Near you" section).
class ConnectProviderCard extends StatelessWidget {
  const ConnectProviderCard({super.key, required this.provider, this.onTap});

  final ProviderModel provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 170,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.surfacePrimary,
          borderRadius: ConnectRadius.lgRadius,
          border: Border.all(color: colors.borderSubtle),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 104,
              width: double.infinity,
              child: Image.network(
                provider.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: colors.bgTertiary),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(color: colors.bgTertiary);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    provider.profession,
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ConnectRating(value: provider.rating),
                      Text(
                        '${provider.distanceKm.toStringAsFixed(1)} km',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textTertiary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
