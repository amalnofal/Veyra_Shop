import '../entities/cart_item.dart';

abstract class CartRepository {
  /// Cart items of [uid], newest first. Emits on every change.
  Stream<List<CartItem>> watchItems(String uid);

  /// Adds [quantity] to the current quantity of the product.
  Future<void> add(String uid, int productId, int quantity);

  Future<void> setQuantity(String uid, int productId, int quantity);

  Future<void> remove(String uid, int productId);
}
