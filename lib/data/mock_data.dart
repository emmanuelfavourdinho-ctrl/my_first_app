import '../models/opportunity_model.dart';
import '../models/provider_model.dart';

/// Placeholder content for wiring up screens before the real API is
/// connected. Replace with a repository/data-layer call.
class MockData {
  MockData._();

  static const providers = <ProviderModel>[
    ProviderModel(
      name: 'Divine Nkemayang',
      profession: 'Plumber',
      imageUrl:
          'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400&h=400&fit=crop&q=80',
      rating: 4.9,
      distanceKm: 1.2,
      jobsCompleted: 34,
      verified: true,
      availableNow: true,
    ),
    ProviderModel(
      name: 'Comfort Ateh',
      profession: 'Hair Stylist',
      imageUrl:
          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400&h=400&fit=crop&q=80',
      rating: 4.8,
      distanceKm: 2.4,
      jobsCompleted: 51,
      verified: true,
    ),
    ProviderModel(
      name: 'Brice Fon',
      profession: 'Electrician',
      imageUrl:
          'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=400&h=400&fit=crop&q=80',
      rating: 5.0,
      distanceKm: 0.8,
      jobsCompleted: 19,
      availableNow: true,
    ),
    ProviderModel(
      name: 'Peter Ndoh',
      profession: 'Plumber',
      imageUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop&q=80',
      rating: 4.6,
      distanceKm: 3.1,
      jobsCompleted: 12,
    ),
  ];

  static const people = <ProviderModel>[
    ProviderModel(
      name: 'Marie Ekwalla',
      profession: 'Photographer',
      imageUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=400&fit=crop&q=80',
      rating: 4.9,
      distanceKm: 1.6,
      jobsCompleted: 34,
      availableNow: true,
    ),
    ProviderModel(
      name: 'Samuel Njie',
      profession: 'Maths Tutor',
      imageUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&q=80',
      rating: 4.7,
      distanceKm: 2.0,
      jobsCompleted: 22,
      availableNow: true,
    ),
  ];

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
