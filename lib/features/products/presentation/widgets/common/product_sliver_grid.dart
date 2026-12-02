import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/product_grid.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../domain/entities/product.dart';
import 'product_card_item.dart';

class ProductSliverGrid extends StatelessWidget {
  const ProductSliverGrid({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      sliver: SliverGrid(
        gridDelegate: productGridDelegate(context),
        delegate: SliverChildBuilderDelegate(
          (_, index) => ProductCardItem(product: products[index]),
          childCount: products.length,
        ),
      ),
    );
  }
}
