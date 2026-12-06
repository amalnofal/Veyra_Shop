// Firestore has its own `Order` enum (for queries); ours is the order entity.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../../../core/error/failures.dart';
import '../../../orders/data/models/order_model.dart';
import '../../../orders/domain/entities/order_status.dart';
import '../../domain/entities/admin_order.dart';

/// Reads `admins/{uid}` (a user is an admin when that document exists; it can
/// only be created by hand in the Firebase console) and manages the orders of
/// all customers.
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

  /// Every `users/{uid}/orders/{id}`. Sorted here instead of in the query,
  /// because ordering a collection group needs a manually created index.
  Stream<List<AdminOrder>> watchAllOrders() {
    return _firestore.collectionGroup('orders').snapshots().map((snapshot) {
      final orders = <AdminOrder>[];
      for (final doc in snapshot.docs) {
        final uid = doc.reference.parent.parent?.id;
        final order = OrderModel.fromDoc(doc.id, doc.data());
        if (uid != null && order != null) {
          orders.add(AdminOrder(uid: uid, order: order));
        }
      }
      orders.sort(_newestFirst);
      return orders;
    });
  }

  /// An order whose server timestamp is still pending counts as the newest.
  static int _newestFirst(AdminOrder a, AdminOrder b) {
    final first = a.order.createdAt;
    final second = b.order.createdAt;
    if (first == null && second == null) return 0;
    if (first == null) return -1;
    if (second == null) return 1;
    return second.compareTo(first);
  }

  Future<void> updateOrderStatus({
    required String uid,
    required String orderId,
    required OrderStatus status,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('orders')
          .doc(orderId)
          .update({'status': status.name});
    } on FirebaseException {
      throw const Failure(
        "We couldn't update the order. Check your connection and try again.",
      );
    }
  }
}
