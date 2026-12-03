import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/widgets/primary_button.dart';
import '../../../../../core/widgets/quantity_selector.dart';
import '../../../../cart/presentation/utils/add_to_cart.dart';
import '../../../../favorites/presentation/cubit/favorites_cubit.dart';
import '../../cubit/product_details_cubit.dart';
import '../../cubit/product_details_state.dart';
import 'favorite_square_button.dart';

class PurchaseRow extends StatelessWidget {
  const PurchaseRow({super.key, required this.state});

  final ProductDetailsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    final product = state.product!;
    final isFavorite = context.select<FavoritesCubit, bool>(
      (favorites) => favorites.state.contains(product.id),
    );

    return Row(
      children: [
        QuantitySelector(
          quantity: state.quantity,
          onDecrement: state.quantity > 1 ? cubit.decrementQuantity : null,
          onIncrement: state.quantity < product.stock
              ? cubit.incrementQuantity
              : null,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: PrimaryButton(
            label: product.inStock ? 'Add to bag' : 'Unavailable',
            icon: Icons.shopping_bag_outlined,
            onPressed: product.inStock
                ? () => addToCart(context, product, quantity: state.quantity)
                : null,
          ),
        ),
        const SizedBox(width: 10),
        FavoriteSquareButton(
          isFavorite: isFavorite,
          onTap: () => context.read<FavoritesCubit>().toggle(product.id),
        ),
      ],
    );
  }
}
