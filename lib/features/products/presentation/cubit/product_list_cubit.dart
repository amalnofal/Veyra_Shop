import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';
import 'list_status.dart';
import 'product_list_state.dart';

class ProductListCubit extends Cubit<ProductListState> {
  ProductListCubit(this._repository, {String? categorySlug})
    : super(ProductListState(categorySlug: categorySlug));

  final ProductRepository _repository;

  /// Ignores late responses from an older request (e.g. before a sort change).
  int _generation = 0;

  Future<void> load() => _fetch(reset: true);

  Future<void> loadMore() {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status != ListStatus.success) {
      return Future.value();
    }
    return _fetch(reset: false);
  }

  Future<void> changeSort(ProductSort sort) {
    if (sort == state.sort) return Future.value();
    emit(state.copyWith(sort: sort));
    return _fetch(reset: true);
  }

  void setPriceRange({double? min, double? max}) {
    // copyWith cannot assign null, so clear first and then apply the range.
    final cleared = state.copyWith(clearPriceFilter: true);
    emit(cleared.copyWith(minPrice: min, maxPrice: max));
  }

  Future<void> _fetch({required bool reset}) async {
    final generation = reset ? ++_generation : _generation;
    final skip = reset ? 0 : state.products.length;

    if (reset) {
      emit(
        state.copyWith(
          status: ListStatus.loading,
          products: const [],
          hasMore: false,
        ),
      );
    } else {
      emit(state.copyWith(isLoadingMore: true));
    }

    try {
      final slug = state.categorySlug;
      final page = slug == null
          ? await _repository.getProducts(
              skip: skip,
              limit: ApiConstants.pageSize,
              sort: state.sort,
            )
          : await _repository.getProductsByCategory(
              slug,
              skip: skip,
              limit: ApiConstants.pageSize,
              sort: state.sort,
            );

      if (isClosed || generation != _generation) return;

      emit(
        state.copyWith(
          status: ListStatus.success,
          products: reset
              ? page.products
              : [...state.products, ...page.products],
          hasMore: page.hasMore,
          isLoadingMore: false,
          total: page.total,
        ),
      );
    } catch (e) {
      if (isClosed || generation != _generation) return;

      if (reset) {
        emit(state.copyWith(status: ListStatus.failure, error: e.toString()));
      } else {
        emit(state.copyWith(isLoadingMore: false, error: e.toString()));
      }
    }
  }
}
