import '../../../orders/domain/entities/order_status.dart';
import '../entities/admin_order.dart';

abstract class AdminRepository {
  /// Emits whether [uid] has an admin document, and again when it changes.
  Stream<bool> watchIsAdmin(String uid);

  /// Orders of every customer, newest first. Emits on every change.
  Stream<List<AdminOrder>> watchAllOrders();

  /// Sets the status of one order. Throws a `Failure` when it cannot be saved.
  Future<void> updateOrderStatus({
    required String uid,
    required String orderId,
    required OrderStatus status,
  });
}
