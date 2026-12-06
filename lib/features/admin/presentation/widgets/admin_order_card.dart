import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../orders/presentation/utils/order_ui.dart';
import '../../../orders/presentation/widgets/order_status_chip.dart';
import '../../../orders/presentation/widgets/order_thumbnails.dart';
import '../../domain/entities/admin_order.dart';

/// One customer order of the admin list; opens its details.
class AdminOrderCard extends StatelessWidget {
  const AdminOrderCard({super.key, required this.adminOrder});

  final AdminOrder adminOrder;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final order = adminOrder.order;
    final count = order.itemCount;

    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: () =>
            context.push(AppRoutes.adminOrderDetails, extra: adminOrder),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(order.orderNumber, style: styles.subtitle),
                  ),
                  OrderStatusChip(status: order.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${order.deliveryAddress.fullName} · ${orderDateLabel(order)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: styles.caption,
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: OrderThumbnails(items: order.items),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        count == 1 ? '1 item' : '$count items',
                        style: styles.caption,
                      ),
                      const SizedBox(height: 2),
                      Text(Formatters.money(order.total), style: styles.price),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
