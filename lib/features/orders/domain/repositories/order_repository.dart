import '../entities/order.dart';

abstract class OrderRepository {
  /// A new order id, created locally (no network). Reusing the same id when
  /// retrying makes [place] safe to repeat: it can never create two orders.
  String newId(String uid);

  /// Saves [order] and removes its products from the cart in one atomic write.
  Future<void> place(String uid, Order order);
}
