import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_snack_bar.dart';
import '../../../products/domain/entities/product.dart';
import '../cubit/add_to_cart_result.dart';
import '../cubit/cart_cubit.dart';

/// Adds the product to the cart and tells the user what happened.
void addToCart(BuildContext context, Product product, {int quantity = 1}) {
  final result = context.read<CartCubit>().add(product, quantity: quantity);
  final message = switch (result) {
    AddToCartResult.added => '${product.title} added to bag',
    AddToCartResult.stockLimit =>
      'Only ${product.stock} available in stock',
  };
  AppSnackBar.show(context, message);
}
