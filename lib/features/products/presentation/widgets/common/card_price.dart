import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../domain/entities/product.dart';

class CardPrice extends StatelessWidget {
  const CardPrice({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          Formatters.money(product.price),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: styles.price,
        ),
        if (product.hasDiscount)
          Text(
            Formatters.money(product.originalPrice),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: styles.priceOld,
          ),
      ],
    );
  }
}
