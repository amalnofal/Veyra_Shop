import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../domain/entities/order.dart';
import '../widgets/order_delivery_section.dart';
import '../widgets/order_items_section.dart';
import '../widgets/order_status_section.dart';
import '../widgets/order_summary_section.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.order});

  /// Passed by the screen that opens this one; null only if the route was
  /// reached without it.
  final Order? order;

  @override
  Widget build(BuildContext context) {
    final order = this.order;

    return Scaffold(
      appBar: AppBar(title: const Text('Order details')),
      body: SafeArea(
        child: order == null
            ? EmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'Order not found',
                message: "We couldn't find this order.",
                actionLabel: 'My orders',
                onAction: () => context.go(AppRoutes.orders),
              )
            : _content(context, order),
      ),
    );
  }

  Widget _content(BuildContext context, Order order) {
    const gap = SizedBox(height: 12);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        context.pagePadding,
        12,
        context.pagePadding,
        24,
      ),
      children: [
        OrderStatusSection(order: order),
        gap,
        OrderItemsSection(order: order),
        gap,
        OrderDeliverySection(address: order.deliveryAddress),
        gap,
        OrderSummarySection(order: order),
      ],
    );
  }
}
