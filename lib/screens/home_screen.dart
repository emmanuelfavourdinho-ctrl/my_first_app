import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/connect_user_profile.dart';
import '../models/provider_model.dart';
import '../services/profile_service.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_chip.dart';
import '../widgets/connect_empty_state.dart';
import '../widgets/connect_opportunity_card.dart';
import '../widgets/connect_person_row.dart';
import '../widgets/connect_provider_card.dart';
import '../widgets/connect_search_field.dart';
import '../widgets/connect_section_header.dart';
import '../widgets/connect_skeleton.dart';
import 'provider_profile_screen.dart';

/// Home — "What's useful around me right now?"
///
/// "Near you" and "People you may need" are live Firestore data via
/// [ProfileService.watchDiscoverableProfiles] — no hardcoded people.
/// Opportunities are still [MockData] until that feature is built.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onSearchTap});

  final VoidCallback? onSearchTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final myUid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<List<ConnectUserProfile>>(
      stream: ProfileService().watchDiscoverableProfiles(),
      builder: (context, snapshot) {
        final loading = snapshot.connectionState == ConnectionState.waiting;
        final people = (snapshot.data ?? const [])
            .where((p) => p.uid != myUid)
            .toList();

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good to see you', style: textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.bolt_rounded, size: 13, color: colors.primary),
                        const SizedBox(width: 4),
                        Text(
                          "What's useful around you right now",
                          style: textTheme.bodySmall?.copyWith(color: colors.textSecondary),
                        ),
                      ],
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
                      const ConnectChip(label: 'Explore', icon: Icons.grid_view_rounded, selected: true),
                      const SizedBox(width: 8),
                      ConnectChip(label: 'Services', icon: Icons.build_outlined, onTap: onSearchTap),
                      const SizedBox(width: 8),
                      ConnectChip(label: 'Jobs', icon: Icons.work_outline_rounded, onTap: onSearchTap),
                      const SizedBox(width: 8),
                      ConnectChip(label: 'Internships', icon: Icons.school_outlined, onTap: onSearchTap),
                      const SizedBox(width: 8),
                      ConnectChip(label: 'People', icon: Icons.groups_outlined, onTap: onSearchTap),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
              sliver: SliverToBoxAdapter(
                child: ConnectSectionHeader(title: 'Near you', onSeeAll: onSearchTap),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 190,
                child: loading
                    ? ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: 3,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, i) => const ConnectSkeleton(width: 170, height: 190, borderRadius: 20),
                      )
                    : people.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Center(
                              child: Text(
                                'No one nearby yet — be the first to invite someone to Connect.',
                                style: textTheme.bodySmall?.copyWith(color: colors.textTertiary),
                              ),
                            ),
                          )
                        : ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: people.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemBuilder: (context, i) {
                              final ProviderModel provider = people[i].toProviderModel();
                              return ConnectProviderCard(
                                provider: provider,
                                onTap: () => _openProfile(context, provider.id),
                              );
                            },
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
                    ConnectFeatureOpportunityCard(opportunity: MockData.opportunities[0]),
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
                    if (loading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          children: [
                            ConnectSkeleton(width: double.infinity, height: 48, borderRadius: 24),
                          ],
                        ),
                      )
                    else if (people.isEmpty)
                      ConnectEmptyState(
                        icon: Icons.groups_outlined,
                        title: 'No one to show yet',
                        message: 'As more people join and complete their profile, they\'ll show up here.',
                      )
                    else
                      ...people.take(4).map(
                            (p) => ConnectPersonRow(
                              provider: p.toProviderModel(),
                              showMetaLine: false,
                              onTap: () => _openProfile(context, p.uid),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _openProfile(BuildContext context, String uid) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProviderProfileScreen(uid: uid)),
    );
  }
}
