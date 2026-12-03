import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/app_snack_bar.dart';
import '../../../../favorites/presentation/cubit/favorites_cubit.dart';
import '../../../domain/entities/product.dart';
import 'product_card.dart';

/// The card used by every product list; opens the product details.
class ProductCardItem extends StatelessWidget {
  const ProductCardItem({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.state.contains(product.id),
    );

    return ProductCard(
      product: product,
      isFavorite: isFavorite,
      onTap: () => context.push('/product/${product.id}'),
      onFavorite: () => context.read<FavoritesCubit>().toggle(product.id),
      onAddToCart: () => AppSnackBar.show(context, 'Cart is coming next.'),
    );
  }
}
