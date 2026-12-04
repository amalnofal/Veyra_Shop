import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/repositories/product_repository.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/cart_line.dart';
import 'cart_cubit.dart';
import 'cart_products_state.dart';
import 'cart_state.dart';

/// Joins the cart lines (ids + quantities) with their products for the
/// Bag screen. Products already loaded are reused, only new ids are fetched.
class CartProductsCubit extends Cubit<CartProductsState> {
  CartProductsCubit(this._products, this._cart)
    : super(const CartProductsState()) {
    _subscription = _cart.stream.listen(_sync);
    _sync(_cart.state);
  }

  final ProductRepository _products;
  final CartCubit _cart;
  late final StreamSubscription<CartState> _subscription;

  void retry() {
    _cart.retry();
    _sync(_cart.state);
  }

  Future<void> _sync(CartState cart) async {
    if (cart.status == ListStatus.failure) {
      emit(const CartProductsState(status: ListStatus.failure));
      return;
    }
    if (cart.status != ListStatus.success) {
      emit(const CartProductsState());
      return;
    }

    final known = {
      for (final line in state.lines) line.product.id: line.product,
    };
    final missing = cart.items
        .map((item) => item.productId)
        .where((id) => !known.containsKey(id))
        .toList();

    if (missing.isNotEmpty) {
      if (state.lines.isEmpty) emit(const CartProductsState());
      try {
        final fetched = await _products.getProductsByIds(missing);
        known.addAll({for (final p in fetched) p.id: p});
      } catch (_) {
        if (!isClosed) {
          emit(const CartProductsState(status: ListStatus.failure));
        }
        return;
      }
      if (isClosed) return;
    }

    // Read the items again: they may have changed while products were loading.
    final items = _cart.state.items;
    emit(
      CartProductsState(
        status: ListStatus.success,
        lines: [
          for (final item in items)
            if (known[item.productId] != null)
              CartLine(product: known[item.productId]!, quantity: item.quantity),
        ],
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
