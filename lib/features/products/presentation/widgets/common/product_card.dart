import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/discount_badge.dart';
import '../../../../../core/widgets/safe_network_image.dart';
import '../../../domain/entities/product.dart';
import '../../utils/product_ui.dart';
import 'card_add_button.dart';
import 'card_heart_button.dart';
import 'card_price.dart';

/// Needs a bounded height from its parent (see `productGridDelegate`).
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onFavorite,
    required this.onAddToCart,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const ColoredBox(color: AppColors.imageBackground),
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: SafeNetworkImage(url: product.thumbnail),
                  ),
                  if (product.discountPercentage > 8)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: DiscountBadge(
                        label: '−${product.discountPercentage.round()}%',
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CardHeartButton(
                      isFavorite: isFavorite,
                      onTap: onFavorite,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.eyebrowLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: styles.small,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: styles.cardTitle,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Expanded(child: CardPrice(product: product)),
                        const SizedBox(width: 6),
                        CardAddButton(
                          enabled: product.inStock,
                          onTap: onAddToCart,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
