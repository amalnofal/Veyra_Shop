import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/cart_item.dart';
import '../models/cart_item_model.dart';

/// Reads and writes `users/{uid}/cart/{productId}`.
class CartRemoteDataSource {
  CartRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _cart(String uid) =>
      _firestore.collection('users').doc(uid).collection('cart');

  Stream<List<CartItem>> watchItems(String uid) {
    return _cart(uid)
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CartItemModel.fromDoc(doc.id, doc.data()))
              .whereType<CartItem>()
              .toList(),
        );
  }

  /// Increment is atomic, so quick taps and several devices never lose a count.
  Future<void> add(String uid, int productId, int quantity) {
    return _cart(uid).doc('$productId').set({
      'productId': productId,
      'quantity': FieldValue.increment(quantity),
      'addedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> setQuantity(String uid, int productId, int quantity) {
    return _cart(uid)
        .doc('$productId')
        .set({'productId': productId, 'quantity': quantity}, SetOptions(merge: true));
  }

  Future<void> remove(String uid, int productId) {
    return _cart(uid).doc('$productId').delete();
  }
}
