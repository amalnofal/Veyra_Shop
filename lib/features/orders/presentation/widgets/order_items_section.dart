import 'package:material_ui/material_ui.dart';

import '../../../checkout/presentation/widgets/checkout_section.dart';
import '../../domain/entities/order.dart';
import 'order_item_row.dart';

class OrderItemsSection extends StatelessWidget {
  const OrderItemsSection({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final count = order.itemCount;

    return CheckoutSection(
      title: count == 1 ? '1 item' : '$count items',
      child: Column(
        children: [
          for (var i = 0; i < order.items.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(height: 1),
              ),
            OrderItemRow(item: order.items[i]),
          ],
        ],
      ),
    );
  }
}
