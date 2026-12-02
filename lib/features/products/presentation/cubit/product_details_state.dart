import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';
import 'list_status.dart';

class ProductDetailsState extends Equatable {
  const ProductDetailsState({
    this.status = ListStatus.initial,
    this.product,
    this.quantity = 1,
    this.imageIndex = 0,
    this.error,
  });

  final ListStatus status;
  final Product? product;
  final int quantity;
  final int imageIndex;
  final String? error;

  ProductDetailsState copyWith({int? quantity, int? imageIndex}) {
    return ProductDetailsState(
      status: status,
      product: product,
      quantity: quantity ?? this.quantity,
      imageIndex: imageIndex ?? this.imageIndex,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, product, quantity, imageIndex, error];
}
