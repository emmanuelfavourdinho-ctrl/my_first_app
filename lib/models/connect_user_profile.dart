import 'package:cloud_firestore/cloud_firestore.dart';

import 'provider_model.dart';

/// Fallback avatar shown until a user uploads a real photo.
const String kDefaultAvatarUrl =
    'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=400&h=400&fit=crop&q=80';

/// The full `users/{uid}` Firestore document, mapped to a Dart object.
///
/// Covers both the account-level fields ([AuthService] writes these at
/// signup) and the provider/discovery fields a user fills in themselves
/// via [EditProfileScreen] — profession, bio, location, skills,
/// availability. [profileComplete] is what gates a new user into the
/// profile-setup flow before they see the rest of the app.
class ConnectUserProfile {
  const ConnectUserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
    this.profession,
    this.bio,
    this.location,
    this.skills = const [],
    this.rating = 0.0,
    this.jobsCompleted = 0,
    this.verified = false,
    this.availableNow = false,
    this.profileComplete = false,
    this.isOnline = false,
  });

  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final String? profession;
  final String? bio;
  final String? location;
  final List<String> skills;
  final double rating;
  final int jobsCompleted;
  final bool verified;
  final bool availableNow;
  final bool profileComplete;
  final bool isOnline;

  factory ConnectUserProfile.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return ConnectUserProfile(
      uid: doc.id,
      name: (data['name'] as String?)?.trim().isNotEmpty == true
          ? data['name'] as String
          : 'Connect user',
      email: data['email'] as String? ?? '',
      photoUrl: data['photoUrl'] as String?,
      profession: data['profession'] as String?,
      bio: data['bio'] as String?,
      location: data['location'] as String?,
      skills: (data['skills'] as List?)?.whereType<String>().toList() ?? const [],
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      jobsCompleted: (data['jobsCompleted'] as num?)?.toInt() ?? 0,
      verified: data['verified'] as bool? ?? false,
      availableNow: data['availableNow'] as bool? ?? false,
      profileComplete: data['profileComplete'] as bool? ?? false,
      isOnline: data['isOnline'] as bool? ?? false,
    );
  }

  /// Maps this Firestore-backed profile onto the display DTO the
  /// card/row widgets already know how to render.
  ///
  /// `distanceKm` defaults to 0 — Connect doesn't have geolocation
  /// wired up yet, so real distance isn't available. Treat any
  /// distance shown in the UI right now as a placeholder until that's
  /// built (see Design Bible §18 — Location Language).
  ProviderModel toProviderModel({double distanceKm = 0}) {
    return ProviderModel(
      id: uid,
      name: name,
      profession: (profession?.trim().isNotEmpty ?? false) ? profession! : 'Connect member',
      imageUrl: photoUrl ?? kDefaultAvatarUrl,
      rating: rating,
      distanceKm: distanceKm,
      jobsCompleted: jobsCompleted,
      verified: verified,
      availableNow: availableNow,
    );
  }
}
