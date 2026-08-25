/// Display-shape for a person on Connect — a plumber, stylist, tutor,
/// photographer, etc. — used by the card/row widgets.
///
/// This is intentionally a thin DTO decoupled from Firestore: build it
/// from a [ConnectUserProfile] via `.toProviderModel()`, so widgets
/// never depend on Firestore types directly.
class ProviderModel {
  const ProviderModel({
    required this.id,
    required this.name,
    required this.profession,
    required this.imageUrl,
    required this.rating,
    required this.distanceKm,
    required this.jobsCompleted,
    this.verified = false,
    this.availableNow = false,
  });

  /// Firestore uid — used to navigate to the full ProviderProfileScreen.
  final String id;
  final String name;
  final String profession;
  final String imageUrl;
  final double rating;
  final double distanceKm;
  final int jobsCompleted;
  final bool verified;
  final bool availableNow;
}
