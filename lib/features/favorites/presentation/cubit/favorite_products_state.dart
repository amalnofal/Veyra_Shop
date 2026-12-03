import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/cubit/list_status.dart';

class FavoriteProductsState extends Equatable {
  const FavoriteProductsState({
    this.status = ListStatus.loading,
    this.products = const [],
  });

  final ListStatus status;
  final List<Product> products;

  @override
  List<Object?> get props => [status, products];
}