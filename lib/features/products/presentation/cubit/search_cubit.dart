import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/api_constants.dart';
import '../../domain/repositories/product_repository.dart';
import 'list_status.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final ProductRepository _repository;
  int _generation = 0;

  Future<void> search(String rawQuery) async {
    final query = rawQuery.trim();
    if (query.isEmpty) {
      clear();
      return;
    }

    final generation = ++_generation;
    final recent = [
      query,
      ...state.recent.where((q) => q.toLowerCase() != query.toLowerCase()),
    ].take(5).toList();

    emit(
      state.copyWith(
        query: query,
        status: ListStatus.loading,
        results: const [],
        hasMore: false,
        recent: recent,
      ),
    );

    try {
      final page = await _repository.searchProducts(
        query,
        skip: 0,
        limit: ApiConstants.pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          status: ListStatus.success,
          results: page.products,
          hasMore: page.hasMore,
          total: page.total,
        ),
      );
    } catch (_) {
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(status: ListStatus.failure));
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status != ListStatus.success) {
      return;
    }
    final generation = _generation;
    emit(state.copyWith(isLoadingMore: true));
    try {
      final page = await _repository.searchProducts(
        state.query,
        skip: state.results.length,
        limit: ApiConstants.pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          results: [...state.results, ...page.products],
          hasMore: page.hasMore,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  /// Resets the results but keeps the recent searches.
  void clear() {
    _generation++;
    emit(SearchState(recent: state.recent));
  }

  void clearRecent() => emit(state.copyWith(recent: const []));
}
