import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../checkout/presentation/widgets/checkout_section.dart';
import '../../domain/entities/order.dart';
import '../utils/order_ui.dart';
import 'order_status_chip.dart';
import 'order_status_timeline.dart';

/// Order number, date, status and the status timeline.
class OrderStatusSection extends StatelessWidget {
  const OrderStatusSection({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return CheckoutSection(
      title: 'Order',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(order.orderNumber, style: styles.title)),
              OrderStatusChip(status: order.status),
            ],
          ),
          const SizedBox(height: 4),
          Text('Placed: ${orderDateLabel(order)}', style: styles.caption),
          const SizedBox(height: 18),
          OrderStatusTimeline(status: order.status),
        ],
      ),
    );
  }
}
