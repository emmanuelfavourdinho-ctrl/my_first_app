import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_avatar.dart';
import '../widgets/connect_chip.dart';
import '../widgets/connect_opportunity_card.dart';
import '../widgets/connect_person_row.dart';
import '../widgets/connect_provider_card.dart';
import '../widgets/connect_search_field.dart';
import '../widgets/connect_section_header.dart';

/// Home — "What's useful around me right now?"
///
/// Structure follows the Design Bible: greeting + location, search,
/// quick-discovery chips, Near you (horizontal cards), Opportunities
/// (feature card + row), People you may need (compact rows).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onSearchTap});

  final VoidCallback? onSearchTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning, Ayuk',
                        style: textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            size: 13,
                            color: colors.brandPrimary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Buea · Available now',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                _RoundIconButton(
                  icon: Icons.notifications_none_rounded,
                  onTap: () {},
                ),
                const SizedBox(width: 8),
                const ConnectAvatar(
                  imageUrl:
                      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop&q=80',
                  size: 38,
                  showRing: false,
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverToBoxAdapter(
            child: ConnectSearchField(readOnly: true, onTap: onSearchTap),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 20),
          sliver: SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  const ConnectChip(
                    label: 'Explore',
                    icon: Icons.grid_view_rounded,
                    selected: true,
                  ),
                  const SizedBox(width: 8),
                  ConnectChip(
                    label: 'Services',
                    icon: Icons.build_outlined,
                    onTap: onSearchTap,
                  ),
                  const SizedBox(width: 8),
                  ConnectChip(
                    label: 'Jobs',
                    icon: Icons.work_outline_rounded,
                    onTap: onSearchTap,
                  ),
                  const SizedBox(width: 8),
                  ConnectChip(
                    label: 'Internships',
                    icon: Icons.school_outlined,
                    onTap: onSearchTap,
                  ),
                  const SizedBox(width: 8),
                  ConnectChip(
                    label: 'People',
                    icon: Icons.groups_outlined,
                    onTap: onSearchTap,
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
          sliver: SliverToBoxAdapter(
            child: ConnectSectionHeader(
              title: 'Near you',
              onSeeAll: onSearchTap,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: MockData.providers.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, i) =>
                  ConnectProviderCard(provider: MockData.providers[i]),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ConnectSectionHeader(title: 'Opportunities'),
                ConnectFeatureOpportunityCard(
                  opportunity: MockData.opportunities[0],
                ),
                ConnectOpportunityRow(opportunity: MockData.opportunities[1]),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 40),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ConnectSectionHeader(title: 'People you may need'),
                ...MockData.people.map(
                  (p) => ConnectPersonRow(provider: p, showMetaLine: false),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.surfaceSecondary,
          border: Border.all(color: colors.borderSubtle),
        ),
        child: Icon(icon, size: 19, color: colors.textPrimary),
      ),
    );
  }
}
