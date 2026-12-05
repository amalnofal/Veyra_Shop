import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/safe_network_image.dart';
import '../../domain/entities/order_item.dart';

/// A product of a placed order, as it was when the order was placed.
class OrderItemRow extends StatelessWidget {
  const OrderItemRow({super.key, required this.item});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 52,
            height: 52,
            child: ColoredBox(
              color: AppColors.imageBackground,
              child: SafeNetworkImage(url: item.thumbnail),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: styles.cardTitle,
              ),
              const SizedBox(height: 2),
              Text(
                '${item.quantity} × ${Formatters.money(item.price)}',
                style: styles.caption,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(Formatters.money(item.total), style: styles.price),
      ],
    );
  }
}
