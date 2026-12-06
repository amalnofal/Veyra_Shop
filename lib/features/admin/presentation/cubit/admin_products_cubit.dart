import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../../../products/presentation/cubit/list_status.dart';
import 'admin_products_state.dart';

class AdminProductsCubit extends Cubit<AdminProductsState> {
  AdminProductsCubit(this._repository) : super(const AdminProductsState());

  final ProductRepository _repository;

  Future<void> load() async {
    emit(const AdminProductsState());
    await _fetch();
  }

  /// Reloads without showing the loading indicator (pull to refresh, or
  /// coming back from the form).
  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    try {
      final products = await _repository.getCustomProducts();
      if (isClosed) return;
      emit(AdminProductsState(products: products, status: ListStatus.success));
    } on Failure catch (e) {
      _fail(e.message);
    } catch (_) {
      _fail("We couldn't load your products. Please try again.");
    }
  }

  void _fail(String message) {
    if (isClosed) return;
    emit(AdminProductsState(status: ListStatus.failure, error: message));
  }

  /// Returns an error message, or null when the product was deleted.
  Future<String?> delete(Product product) async {
    try {
      await _repository
          .deleteCustomProduct(product.id)
          .timeout(const Duration(seconds: 15));
      if (!isClosed) {
        emit(
          AdminProductsState(
            products: [
              for (final p in state.products)
                if (p.id != product.id) p,
            ],
            status: ListStatus.success,
          ),
        );
      }
      return null;
    } on Failure catch (e) {
      return e.message;
    } on TimeoutException {
      return "We couldn't delete the product. Check your connection and try again.";
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }
}
