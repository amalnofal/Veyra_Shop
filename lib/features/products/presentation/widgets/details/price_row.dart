import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../domain/entities/product.dart';

class PriceRow extends StatelessWidget {
  const PriceRow({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: [
        Text(Formatters.money(product.price), style: styles.priceLarge),
        if (product.hasDiscount) ...[
          Text(
            Formatters.money(product.originalPrice),
            style: styles.priceOldLarge,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.successSoft,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              'Save ${product.discountPercentage.round()}%',
              style: styles.badge.copyWith(color: AppColors.success),
            ),
          ),
        ],
      ],
    );
  }
}
