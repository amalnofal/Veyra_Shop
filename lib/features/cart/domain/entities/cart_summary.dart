import 'package:equatable/equatable.dart';

import '../../../../core/constants/api_constants.dart';
import 'cart_line.dart';

/// Totals of the cart. Shipping is free from the threshold, flat below it.
class CartSummary extends Equatable {
  const CartSummary({required this.itemCount, required this.subtotal});

  factory CartSummary.fromLines(List<CartLine> lines) {
    var itemCount = 0;
    var cents = 0;
    for (final line in lines) {
      itemCount += line.quantity;
      // Summing whole cents avoids floating point drift (e.g. 0.1 + 0.2).
      cents += (line.product.price * 100).round() * line.quantity;
    }
    return CartSummary(itemCount: itemCount, subtotal: cents / 100);
  }

  final int itemCount;
  final double subtotal;

  bool get isEmpty => itemCount == 0;

  bool get hasFreeShipping => subtotal >= ApiConstants.freeShippingThreshold;

  double get shipping =>
      isEmpty || hasFreeShipping ? 0 : ApiConstants.flatShippingFee;

  double get total => subtotal + shipping;

  /// How much more the user must add to get free shipping.
  double get amountToFreeShipping =>
      hasFreeShipping ? 0 : ApiConstants.freeShippingThreshold - subtotal;

  /// 0 to 1, for the free shipping progress bar.
  double get freeShippingProgress =>
      (subtotal / ApiConstants.freeShippingThreshold).clamp(0.0, 1.0).toDouble();

  @override
  List<Object?> get props => [itemCount, subtotal];
}
