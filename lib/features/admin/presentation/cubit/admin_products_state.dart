import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/cubit/list_status.dart';

class AdminProductsState extends Equatable {
  const AdminProductsState({
    this.products = const [],
    this.status = ListStatus.loading,
    this.error,
  });

  /// The products stored in Firestore, newest first.
  final List<Product> products;
  final ListStatus status;
  final String? error;

  @override
  List<Object?> get props => [products, status, error];
}
