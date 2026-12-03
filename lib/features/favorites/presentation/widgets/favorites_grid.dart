import 'package:material_ui/material_ui.dart';

import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/widgets/common/product_sliver_grid.dart';

class FavoritesGrid extends StatelessWidget {
  const FavoritesGrid({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        ProductSliverGrid(products: products),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
