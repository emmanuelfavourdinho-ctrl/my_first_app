/// A person offering a service or skill on Connect — a plumber,
/// stylist, tutor, photographer, etc.
///
/// Used for both "Near you" discovery cards and compact person rows
/// in Explore and the Home "People you may need" section.
class ProviderModel {
  const ProviderModel({
    required this.name,
    required this.profession,
    required this.imageUrl,
    required this.rating,
    required this.distanceKm,
    required this.jobsCompleted,
    this.verified = false,
    this.availableNow = false,
  });

  final String name;
  final String profession;
  final String imageUrl;
  final double rating;
  final double distanceKm;
  final int jobsCompleted;
  final bool verified;
  final bool availableNow;
}
