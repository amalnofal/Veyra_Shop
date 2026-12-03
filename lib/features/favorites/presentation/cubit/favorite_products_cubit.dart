import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/repositories/product_repository.dart';
import '../../../products/presentation/cubit/list_status.dart';
import 'favorite_products_state.dart';
import 'favorites_cubit.dart';
import 'favorites_state.dart';

/// Turns the favorite ids into full products for the Favorites screen.
/// Products already loaded are reused, only new ids are fetched.
class FavoriteProductsCubit extends Cubit<FavoriteProductsState> {
  FavoriteProductsCubit(this._products, this._favorites)
    : super(const FavoriteProductsState()) {
    _subscription = _favorites.stream.listen(_sync);
    _sync(_favorites.state);
  }

  final ProductRepository _products;
  final FavoritesCubit _favorites;
  late final StreamSubscription<FavoritesState> _subscription;

  void retry() {
    _favorites.retry();
    _sync(_favorites.state);
  }

  Future<void> _sync(FavoritesState favorites) async {
    if (favorites.status == ListStatus.failure) {
      emit(const FavoriteProductsState(status: ListStatus.failure));
      return;
    }
    if (favorites.status != ListStatus.success) {
      emit(const FavoriteProductsState());
      return;
    }

    final known = {for (final p in state.products) p.id: p};
    final missing = favorites.ids
        .where((id) => !known.containsKey(id))
        .toList();

    if (missing.isNotEmpty) {
      if (state.products.isEmpty) emit(const FavoriteProductsState());
      try {
        final fetched = await _products.getProductsByIds(missing);
        known.addAll({for (final p in fetched) p.id: p});
      } catch (_) {
        if (!isClosed) {
          emit(const FavoriteProductsState(status: ListStatus.failure));
        }
        return;
      }
      if (isClosed) return;
    }

    // Read the ids again: they may have changed while products were loading.
    final ids = _favorites.state.ids;
    emit(
      FavoriteProductsState(
        status: ListStatus.success,
        products: [
          for (final id in ids)
            if (known[id] != null) known[id]!,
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
