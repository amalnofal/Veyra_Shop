import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../auth/presentation/cubit/form_status.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../../../products/presentation/cubit/list_status.dart';
import 'admin_product_form_state.dart';

/// Loads the category list and saves the product of the add / edit form.
class AdminProductFormCubit extends Cubit<AdminProductFormState> {
  AdminProductFormCubit(this._repository) : super(const AdminProductFormState());

  final ProductRepository _repository;

  Future<void> loadCategories() async {
    emit(state.copyWith(categoriesStatus: ListStatus.loading));
    try {
      final categories = await _repository.getCategories();
      if (isClosed) return;
      emit(
        state.copyWith(
          categories: categories,
          categoriesStatus: ListStatus.success,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(categoriesStatus: ListStatus.failure));
    }
  }

  /// Creates the product when its id is 0, otherwise updates it.
  Future<void> save(Product product) async {
    if (state.isSubmitting) return;

    emit(state.copyWith(status: FormStatus.submitting));
    try {
      await _repository
          .saveCustomProduct(product)
          .timeout(const Duration(seconds: 15));
      if (isClosed) return;
      emit(state.copyWith(status: FormStatus.success));
    } on Failure catch (e) {
      _fail(e.message);
    } on TimeoutException {
      _fail("We couldn't save the product. Check your connection and try again.");
    } catch (_) {
      _fail('Something went wrong. Please try again.');
    }
  }

  void _fail(String message) {
    if (isClosed) return;
    emit(state.copyWith(status: FormStatus.failure, error: message));
  }
}
