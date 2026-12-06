import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../orders/presentation/widgets/order_delivery_section.dart';
import '../../../orders/presentation/widgets/order_items_section.dart';
import '../../../orders/presentation/widgets/order_status_section.dart';
import '../../../orders/presentation/widgets/order_summary_section.dart';
import '../cubit/admin_order_details_cubit.dart';
import '../cubit/admin_order_details_state.dart';
import '../widgets/order_status_picker.dart';

/// A customer's order with the controls to change its status.
class AdminOrderDetailsScreen extends StatelessWidget {
  const AdminOrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 12);
    final padding = context.pagePadding;

    return Scaffold(
      appBar: AppBar(title: const Text('Order details')),
      body: SafeArea(
        child: BlocBuilder<AdminOrderDetailsCubit, AdminOrderDetailsState>(
          builder: (context, state) {
            final order = state.order;
            return ListView(
              padding: EdgeInsets.fromLTRB(padding, 12, padding, 24),
              children: [
                OrderStatusSection(order: order),
                gap,
                const OrderStatusPicker(),
                gap,
                OrderItemsSection(order: order),
                gap,
                OrderDeliverySection(address: order.deliveryAddress),
                gap,
                OrderSummarySection(order: order),
              ],
            );
          },
        ),
      ),
    );
  }
}
