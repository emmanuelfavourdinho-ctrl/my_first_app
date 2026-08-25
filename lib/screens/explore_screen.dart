import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/connect_user_profile.dart';
import '../services/profile_service.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_chip.dart';
import '../widgets/connect_empty_state.dart';
import '../widgets/connect_person_row.dart';
import '../widgets/connect_search_field.dart';
import '../widgets/connect_skeleton.dart';
import 'provider_profile_screen.dart';

/// Explore / Search — the discovery engine. Reads live from Firestore
/// via [ProfileService.watchDiscoverableProfiles]; filtering by name,
/// profession, and skills happens client-side over that stream (no
/// full-text search index set up yet — fine at small scale, revisit
/// with Algolia/Typesense if the user base grows).
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

enum _Filter { all, verified, availableNow, topRated }

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  _Filter _activeFilter = _Filter.all;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ConnectUserProfile> _applyFilters(List<ConnectUserProfile> people, String? myUid) {
    var results = people.where((p) => p.uid != myUid).toList();

    if (_query.trim().isNotEmpty) {
      final q = _query.trim().toLowerCase();
      results = results.where((p) {
        final haystack = [p.name, p.profession ?? '', ...p.skills].join(' ').toLowerCase();
        return haystack.contains(q);
      }).toList();
    }

    switch (_activeFilter) {
      case _Filter.verified:
        results = results.where((p) => p.verified).toList();
        break;
      case _Filter.availableNow:
        results = results.where((p) => p.availableNow).toList();
        break;
      case _Filter.topRated:
        results = results.where((p) => p.rating >= 4.5).toList();
        break;
      case _Filter.all:
        break;
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final myUid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<List<ConnectUserProfile>>(
      stream: ProfileService().watchDiscoverableProfiles(),
      builder: (context, snapshot) {
        final loading = snapshot.connectionState == ConnectionState.waiting;
        final results = _applyFilters(snapshot.data ?? const [], myUid);

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(4, 14, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.maybePop(context),
                      icon: Icon(Icons.arrow_back_rounded, color: colors.textPrimary),
                    ),
                    Expanded(child: Text('Explore', style: textTheme.titleLarge, textAlign: TextAlign.center)),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              sliver: SliverToBoxAdapter(
                child: ConnectSearchField(
                  controller: _searchController,
                  hint: 'Search by name, profession, or skill',
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 16),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      ConnectChip(
                        label: 'All',
                        selected: _activeFilter == _Filter.all,
                        onTap: () => setState(() => _activeFilter = _Filter.all),
                      ),
                      const SizedBox(width: 8),
                      ConnectChip(
                        label: 'Top rated',
                        icon: Icons.star_rounded,
                        selected: _activeFilter == _Filter.topRated,
                        onTap: () => setState(() => _activeFilter = _Filter.topRated),
                      ),
                      const SizedBox(width: 8),
                      ConnectChip(
                        label: 'Verified',
                        icon: Icons.verified_rounded,
                        selected: _activeFilter == _Filter.verified,
                        onTap: () => setState(() => _activeFilter = _Filter.verified),
                      ),
                      const SizedBox(width: 8),
                      ConnectChip(
                        label: 'Available now',
                        selected: _activeFilter == _Filter.availableNow,
                        onTap: () => setState(() => _activeFilter = _Filter.availableNow),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
              sliver: SliverToBoxAdapter(
                child: Text(
                  loading ? 'Loading…' : '${results.length} ${results.length == 1 ? 'result' : 'results'}',
                  style: textTheme.bodySmall?.copyWith(color: colors.textSecondary),
                ),
              ),
            ),
            if (loading)
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => const Padding(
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
                    ),
                    childCount: 4,
                  ),
                ),
              )
            else if (results.isEmpty)
              SliverToBoxAdapter(
                child: ConnectEmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No results',
                  message: _query.trim().isEmpty
                      ? 'No one matches these filters yet.'
                      : 'Nothing matches "$_query" yet — try a different search.',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => Column(
                      children: [
                        ConnectPersonRow(
                          provider: results[i].toProviderModel(),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ProviderProfileScreen(uid: results[i].uid)),
                          ),
                        ),
                        if (i != results.length - 1) Divider(height: 1, color: colors.divider),
                      ],
                    ),
                    childCount: results.length,
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        );
      },
    );
  }
}
