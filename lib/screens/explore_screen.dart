import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_chip.dart';
import '../widgets/connect_person_row.dart';
import '../widgets/connect_search_field.dart';
import '../widgets/connect_skeleton.dart';

/// Explore / Search — the discovery engine. Understands people,
/// services, jobs, and opportunities; surfaces relevance, distance,
/// rating, verification, and availability without overwhelming the
/// user with every data point.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController(text: 'Plumber');
  int _activeFilter = 0;

  static const _filters = [
    'Near me',
    'Within 5 km',
    'Top rated',
    'Verified',
    'Available today',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final results = MockData.providers;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(4, 14, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: colors.textPrimary,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Explore',
                    style: textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.tune_rounded, color: colors.textPrimary),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          sliver: SliverToBoxAdapter(
            child: ConnectSearchField(
              controller: _searchController,
              hint: 'Search people, services, jobs...',
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 16),
          sliver: SliverToBoxAdapter(
            child: SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => ConnectChip(
                  label: _filters[i],
                  selected: i == _activeFilter,
                  onTap: () => setState(() => _activeFilter = i),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
          sliver: SliverToBoxAdapter(
            child: Text(
              '128 results near Buea',
              style: textTheme.bodySmall?.copyWith(color: colors.textSecondary),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, i) {
              if (i == results.length) {
                // Loading-more skeleton row — mirrors the real row layout.
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      ConnectSkeleton(width: 50, height: 50, borderRadius: 25),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ConnectSkeleton(width: 120, height: 13),
                            SizedBox(height: 6),
                            ConnectSkeleton(width: 160, height: 11),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                children: [
                  ConnectPersonRow(provider: results[i]),
                  if (i != results.length - 1)
                    Divider(height: 1, color: colors.borderSubtle),
                ],
              );
            }, childCount: results.length + 1),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }
}
