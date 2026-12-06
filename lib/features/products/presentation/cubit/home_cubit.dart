import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';
import 'home_state.dart';
import 'list_status.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final ProductRepository _repository;

  static const _heroCategory = 'furniture';

  Future<void> load() => _fetch(showLoading: true);

  /// Pull to refresh: reloads the catalog (including new admin products)
  /// without replacing the screen with a loading state.
  Future<void> refresh() {
    _repository.invalidateCustomProducts();
    return _fetch(showLoading: false);
  }

  Future<void> _fetch({required bool showLoading}) async {
    if (showLoading) emit(const HomeState(status: ListStatus.loading));
    try {
      final categoriesFuture = _repository.getCategories();
      final featuredFuture = _repository.getProducts(skip: 0, limit: 8);
      final dealsFuture = _repository.getProducts(
        skip: 0,
        limit: 8,
        sort: ProductSort.bestDeals,
      );
      final categories = await categoriesFuture;
      final featured = await featuredFuture;
      final deals = await dealsFuture;

      // Decorative extras: a failure here must not break the screen.
      Map<String, String> thumbnails = const {};
      try {
        thumbnails = await _repository.getCategoryThumbnails();
      } catch (_) {}

      Product? hero;
      try {
        final page = await _repository.getProductsByCategory(
          _heroCategory,
          skip: 0,
          limit: 1,
        );
        if (page.products.isNotEmpty) hero = page.products.first;
      } catch (_) {}
      hero ??= featured.products.isNotEmpty ? featured.products.first : null;

      if (isClosed) return;
      emit(
        HomeState(
          status: ListStatus.success,
          categories: categories,
          featured: featured.products,
          deals: deals.products,
          thumbnails: thumbnails,
          hero: hero,
        ),
      );
    } catch (e) {
      // A failed refresh keeps what is already on screen.
      if (isClosed || !showLoading) return;
      emit(HomeState(status: ListStatus.failure, error: e.toString()));
    }
  }
}
