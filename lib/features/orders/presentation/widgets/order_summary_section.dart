import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../cart/presentation/widgets/cart_summary_row.dart';
import '../../../checkout/presentation/widgets/checkout_section.dart';
import '../../domain/entities/order.dart';

/// Payment method and the totals of a placed order.
class OrderSummarySection extends StatelessWidget {
  const OrderSummarySection({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final isFree = order.shippingFee == 0;

    return CheckoutSection(
      title: 'Payment',
      child: Column(
        children: [
          CartSummaryRow(label: 'Method', value: order.paymentMethod.label),
          const SizedBox(height: 8),
          CartSummaryRow(
            label: 'Subtotal',
            value: Formatters.money(order.subtotal),
          ),
          const SizedBox(height: 8),
          CartSummaryRow(
            label: 'Shipping',
            value: isFree ? 'Free' : Formatters.money(order.shippingFee),
            valueColor: isFree ? AppColors.success : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1),
          ),
          CartSummaryRow(
            label: 'Total',
            value: Formatters.money(order.total),
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
