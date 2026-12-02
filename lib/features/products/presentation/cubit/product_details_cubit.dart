import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/product_repository.dart';
import 'list_status.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._repository, this.productId)
    : super(const ProductDetailsState());

  final ProductRepository _repository;
  final int productId;

  Future<void> load() async {
    emit(const ProductDetailsState(status: ListStatus.loading));
    try {
      final product = await _repository.getProduct(productId);
      if (isClosed) return;
      emit(ProductDetailsState(status: ListStatus.success, product: product));
    } catch (_) {
      if (isClosed) return;
      emit(
        const ProductDetailsState(
          status: ListStatus.failure,
          error: "We couldn't load this product. Please try again.",
        ),
      );
    }
  }

  void incrementQuantity() {
    final product = state.product;
    if (product != null && state.quantity < product.stock) {
      emit(state.copyWith(quantity: state.quantity + 1));
    }
  }

  void decrementQuantity() {
    if (state.quantity > 1) emit(state.copyWith(quantity: state.quantity - 1));
  }

  void selectImage(int index) => emit(state.copyWith(imageIndex: index));
}
