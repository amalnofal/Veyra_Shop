// Firestore has its own `Order` enum (for queries); ours is the order entity.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../domain/entities/order.dart';
import '../models/order_model.dart';

/// Reads and writes `users/{uid}/orders/{orderId}`.
class OrderRemoteDataSource {
  OrderRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _firestore.collection('users').doc(uid);

  String newId(String uid) => _user(uid).collection('orders').doc().id;

  Stream<List<Order>> watchOrders(String uid) {
    return _user(uid)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => OrderModel.fromDoc(doc.id, doc.data()))
              .whereType<Order>()
              .toList(),
        );
  }

  /// The order and the emptied cart are one batch, so they never disagree:
  /// either the order exists and the bought lines are gone, or nothing changed.
  /// `set` on a fixed id makes a retry overwrite the same order.
  Future<void> place(String uid, Order order) {
    final user = _user(uid);
    final batch = _firestore.batch()
      ..set(user.collection('orders').doc(order.id), {
        ...OrderModel.toMap(order),
        'createdAt': FieldValue.serverTimestamp(),
      });
    for (final item in order.items) {
      batch.delete(user.collection('cart').doc('${item.productId}'));
    }
    return batch.commit();
  }
}
