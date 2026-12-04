import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

/// A cart item joined with its product details.
class CartLine extends Equatable {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get total => product.price * quantity;

  @override
  List<Object?> get props => [product, quantity];
}
