import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/formatters.dart';
import '../../../../../core/utils/product_grid.dart';
import '../../../../../core/utils/responsive.dart';
import '../../cubit/categories_state.dart';
import 'category_card.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key, required this.state});

  final CategoriesState state;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;
    final imageHeight = productCardWidth(context) / CategoryCard.categoryImageRatio;

    return GridView.builder(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 28),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        mainAxisExtent: imageHeight + 30 + 52 * context.contentScale,
      ),
      itemCount: state.categories.length,
      itemBuilder: (_, index) {
        final category = state.categories[index];
        return CategoryCard(
          number: index + 1,
          name: Formatters.slugToTitle(category.slug),
          imageUrl: state.thumbnails[category.slug],
          highlighted: index == 0,
          onTap: () => context.push('/products?category=${category.slug}'),
        );
      },
    );
  }
}
