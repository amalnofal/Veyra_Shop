import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/safe_network_image.dart';
import '../../domain/entities/order_item.dart';

/// Up to three product images of an order, then "+N" for the rest.
class OrderThumbnails extends StatelessWidget {
  const OrderThumbnails({super.key, required this.items});

  final List<OrderItem> items;

  static const _maxShown = 3;

  @override
  Widget build(BuildContext context) {
    final shown = items.take(_maxShown).toList();
    final hidden = items.length - shown.length;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in shown)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 44,
                height: 44,
                child: ColoredBox(
                  color: AppColors.imageBackground,
                  child: SafeNetworkImage(url: item.thumbnail),
                ),
              ),
            ),
          ),
        if (hidden > 0)
          Text('+$hidden', style: context.textStyles.labelStrong),
      ],
    );
  }
}
