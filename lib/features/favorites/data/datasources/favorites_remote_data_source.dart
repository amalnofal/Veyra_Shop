import 'package:cloud_firestore/cloud_firestore.dart';

/// Reads and writes `users/{uid}/favorites/{productId}`.
class FavoritesRemoteDataSource {
  FavoritesRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _favorites(String uid) =>
      _firestore.collection('users').doc(uid).collection('favorites');

  Stream<List<int>> watchIds(String uid) {
    return _favorites(uid)
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => int.tryParse(doc.id))
              .whereType<int>()
              .toList(),
        );
  }

  Future<void> add(String uid, int productId) {
    return _favorites(uid)
        .doc('$productId')
        .set({'productId': productId, 'addedAt': FieldValue.serverTimestamp()});
  }

  Future<void> remove(String uid, int productId) {
    return _favorites(uid).doc('$productId').delete();
  }
}
