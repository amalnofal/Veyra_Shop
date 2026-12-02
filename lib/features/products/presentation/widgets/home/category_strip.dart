import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/formatters.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../domain/entities/category.dart';
import 'category_tile.dart';

class CategoryStrip extends StatelessWidget {
  const CategoryStrip({
    super.key,
    required this.categories,
    required this.thumbnails,
  });

  final List<ProductCategory> categories;
  final Map<String, String> thumbnails;

  static const _tileSize = 86.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _tileSize + 8 + 30 * context.contentScale,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final category = categories[index];
          return CategoryTile(
            size: _tileSize,
            name: Formatters.slugToTitle(category.slug),
            imageUrl: thumbnails[category.slug],
            onTap: () => context.push('/products?category=${category.slug}'),
          );
        },
      ),
    );
  }
}
