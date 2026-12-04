import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/quantity_selector.dart';
import '../../../../core/widgets/safe_network_image.dart';
import '../../domain/entities/cart_line.dart';
import '../cubit/cart_cubit.dart';

/// One product in the bag: image, title, quantity controls and line total.
class CartLineTile extends StatelessWidget {
  const CartLineTile({super.key, required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final cart = context.read<CartCubit>();
    final product = line.product;
    final radius = BorderRadius.circular(14);

    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: () => context.push('/product/${product.id}'),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 88,
                  height: 88,
                  child: ColoredBox(
                    color: AppColors.imageBackground,
                    child: SafeNetworkImage(url: product.thumbnail),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              product.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: styles.cardTitle,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Remove',
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints.tightFor(
                            width: 30,
                            height: 30,
                          ),
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.mutedLight,
                          ),
                          onPressed: () => cart.remove(product.id),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${Formatters.money(product.price)} each',
                      style: styles.caption,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        QuantitySelector(
                          quantity: line.quantity,
                          onDecrement: line.quantity > 1
                              ? () => cart.setQuantity(
                                  product.id,
                                  line.quantity - 1,
                                )
                              : null,
                          onIncrement: line.quantity < product.stock
                              ? () => cart.setQuantity(
                                  product.id,
                                  line.quantity + 1,
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                Formatters.money(line.total),
                                style: styles.price,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
