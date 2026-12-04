import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/safe_network_image.dart';
import '../../../cart/domain/entities/cart_line.dart';

/// A compact, read-only line of the order review.
class CheckoutItemRow extends StatelessWidget {
  const CheckoutItemRow({super.key, required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final product = line.product;

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 52,
            height: 52,
            child: ColoredBox(
              color: AppColors.imageBackground,
              child: SafeNetworkImage(url: product.thumbnail),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: styles.cardTitle,
              ),
              const SizedBox(height: 2),
              Text(
                '${line.quantity} × ${Formatters.money(product.price)}',
                style: styles.caption,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(Formatters.money(line.total), style: styles.price),
      ],
    );
  }
}
