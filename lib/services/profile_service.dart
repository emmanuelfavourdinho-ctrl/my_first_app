import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/connect_user_profile.dart';

/// Reads and writes `users/{uid}` profile data beyond the account-level
/// fields [AuthService] owns — profession, bio, location, skills,
/// availability, and the [ConnectUserProfile.profileComplete] flag.
class ProfileService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users => _db.collection('users');

  /// Live updates for a single profile — used by [AuthGate] to decide
  /// whether a signed-in user still needs to complete setup, and by
  /// [ProviderProfileScreen] to render someone's profile.
  Stream<ConnectUserProfile?> watchProfile(String uid) {
    return _users.doc(uid).snapshots().map((doc) => doc.exists ? ConnectUserProfile.fromDoc(doc) : null);
  }

  /// Saves the fields a user fills in about themselves and marks the
  /// profile complete, so [AuthGate] lets them through to the app.
  Future<void> saveProfileDetails({
    required String uid,
    required String name,
    String? profession,
    String? bio,
    String? location,
    List<String> skills = const [],
    bool availableNow = false,
  }) {
    return _users.doc(uid).update({
      'name': name.trim(),
      'profession': (profession?.trim().isNotEmpty ?? false) ? profession!.trim() : null,
      'bio': (bio?.trim().isNotEmpty ?? false) ? bio!.trim() : null,
      'location': (location?.trim().isNotEmpty ?? false) ? location!.trim() : null,
      'skills': skills,
      'availableNow': availableNow,
      'profileComplete': true,
    });
  }

  /// Live list of everyone with a completed profile — powers Home's
  /// "Near you" / "People you may need" and Explore's results.
  ///
  /// Ordered by `createdAt` (always set at signup) rather than
  /// `lastSeen` — Firestore excludes documents missing the sort field
  /// entirely, and a brand-new profile has `lastSeen` unset until the
  /// user's next login. No geolocation yet either, so this isn't
  /// actually distance-sorted — swap in a geo query once location
  /// data is being collected.
  Stream<List<ConnectUserProfile>> watchDiscoverableProfiles({int limit = 40}) {
    return _users
        .where('profileComplete', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(ConnectUserProfile.fromDoc).toList());
  }
}
