import 'package:cloud_firestore/cloud_firestore.dart';

/// Reads `admins/{uid}`. A user is an admin when that document exists; it can
/// only be created by hand in the Firebase console.
class AdminRemoteDataSource {
  AdminRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<bool> watchIsAdmin(String uid) {
    return _firestore
        .collection('admins')
        .doc(uid)
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }
}
