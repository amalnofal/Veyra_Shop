import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/product.dart';

class RatingRow extends StatelessWidget {
  const RatingRow({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 18, color: AppColors.star),
        const SizedBox(width: 4),
        Text(product.rating.toStringAsFixed(1), style: styles.labelStrong),
        if (product.reviews.isNotEmpty) ...[
          const SizedBox(width: 8),
          Text('${product.reviews.length} reviews', style: styles.caption),
        ],
      ],
    );
  }
}
