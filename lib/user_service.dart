import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_first_app/models/user_model.dart';

class UserService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// All registered users except the current one — for the "new chat" screen.
  Stream<List<AppUser>> streamAllUsersExcept(String currentUid) {
    return _db.collection('users').snapshots().map((snapshot) {
      return snapshot.docs
          .where((doc) => doc.id != currentUid)
          .map((doc) => AppUser.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  /// Live user doc — used to show a chat partner's name/online status in real time.
  Stream<AppUser?> streamUser(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return AppUser.fromMap(doc.id, doc.data()!);
    });
  }

  Future<AppUser?> getUser(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return AppUser.fromMap(doc.id, doc.data()!);
  }
}
