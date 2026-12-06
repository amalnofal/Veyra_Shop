import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';
import '../../../products/domain/entities/product.dart';
import 'admin_product_tile.dart';

class AdminProductsList extends StatelessWidget {
  const AdminProductsList({
    super.key,
    required this.products,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final List<Product> products;
  final Future<void> Function() onRefresh;
  final ValueChanged<Product> onEdit;
  final ValueChanged<Product> onDelete;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        // Extra bottom space keeps the last tile clear of the add button.
        padding: EdgeInsets.fromLTRB(padding, 16, padding, 96),
        itemCount: products.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                '${products.length} added by you. DummyJSON products are '
                'read-only.',
                style: context.textStyles.caption,
              ),
            );
          }
          final product = products[index - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AdminProductTile(
              product: product,
              onEdit: () => onEdit(product),
              onDelete: () => onDelete(product),
            ),
          );
        },
      ),
    );
  }
}
