import '../../domain/entities/cart_item.dart';

abstract final class CartItemModel {
  /// Returns null for documents that are not a valid cart line.
  static CartItem? fromDoc(String id, Map<String, dynamic> data) {
    final productId = int.tryParse(id);
    final quantity = (data['quantity'] as num?)?.toInt() ?? 0;
    if (productId == null || quantity < 1) return null;
    return CartItem(productId: productId, quantity: quantity);
  }
}
