import 'package:equatable/equatable.dart';

import 'product.dart';

class ProductPage extends Equatable {
  const ProductPage({
    required this.products,
    required this.total,
    required this.skip,
  });

  final List<Product> products;
  final int total;
  final int skip;

  int get nextSkip => skip + products.length;

  bool get hasMore => nextSkip < total && products.isNotEmpty;

  @override
  List<Object?> get props => [products, total, skip];
}
