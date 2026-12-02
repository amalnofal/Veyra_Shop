import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/product_repository.dart';
import 'categories_state.dart';
import 'list_status.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._repository) : super(const CategoriesState());

  final ProductRepository _repository;

  Future<void> load() async {
    emit(const CategoriesState(status: ListStatus.loading));
    try {
      final categories = await _repository.getCategories();
      // Thumbnails are optional: a failure must not hide the categories.
      Map<String, String> thumbnails = const {};
      try {
        thumbnails = await _repository.getCategoryThumbnails();
      } catch (_) {}
      if (isClosed) return;
      emit(
        CategoriesState(
          status: ListStatus.success,
          categories: categories,
          thumbnails: thumbnails,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(CategoriesState(status: ListStatus.failure, error: e.toString()));
    }
  }
}
