import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/product_grid.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../domain/entities/product.dart';
import 'product_card_item.dart';

class ProductCarousel extends StatelessWidget {
  const ProductCarousel({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final cardWidth = (context.screenWidth * 0.46).clamp(150.0, 220.0).toDouble();

    return SizedBox(
      height: productCardHeight(cardWidth, context.contentScale) + 4,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: context.pagePadding,
          vertical: 2,
        ),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(width: 11),
        itemBuilder: (_, index) => SizedBox(
          width: cardWidth,
          child: ProductCardItem(product: products[index]),
        ),
      ),
    );
  }
}
