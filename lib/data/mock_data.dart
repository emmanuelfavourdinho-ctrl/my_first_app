import '../models/opportunity_model.dart';

/// Placeholder content for features not yet backed by real data.
///
/// Providers/people are NOT here anymore — Home and Explore read
/// live from Firestore via [ProfileService]. Opportunities remain
/// mock until that feature (jobs/internships posting + storage) is
/// built; swap this out for a real OpportunityService at that point.
class MockData {
  MockData._();

  static const opportunities = <OpportunityModel>[
    OpportunityModel(
      title: 'Junior Frontend Developer',
      organization: 'Buea Tech Hub',
      location: 'Buea',
      type: 'Internship',
      deadline: 'Sep 5',
    ),
    OpportunityModel(
      title: 'Sales Associate',
      organization: 'Mboppi Traders',
      location: 'Douala',
      type: 'Full-time',
    ),
  ];
}
