import 'package:equatable/equatable.dart';

import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/cart_item.dart';

class CartState extends Equatable {
  const CartState({this.items = const [], this.status = ListStatus.loading});

  /// Cart lines, newest first.
  final List<CartItem> items;
  final ListStatus status;

  /// Total number of units in the cart.
  int get count => items.fold(0, (sum, item) => sum + item.quantity);

  int quantityOf(int productId) {
    for (final item in items) {
      if (item.productId == productId) return item.quantity;
    }
    return 0;
  }

  @override
  List<Object?> get props => [items, status];
}
