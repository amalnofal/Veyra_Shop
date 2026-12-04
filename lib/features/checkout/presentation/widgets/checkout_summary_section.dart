import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../cart/domain/entities/cart_summary.dart';
import '../../../cart/presentation/widgets/cart_summary_row.dart';
import 'checkout_section.dart';

class CheckoutSummarySection extends StatelessWidget {
  const CheckoutSummarySection({super.key, required this.summary});

  final CartSummary summary;

  @override
  Widget build(BuildContext context) {
    final isFree = summary.shipping == 0;

    return CheckoutSection(
      title: 'Order summary',
      child: Column(
        children: [
          CartSummaryRow(
            label: 'Subtotal',
            value: Formatters.money(summary.subtotal),
          ),
          const SizedBox(height: 8),
          CartSummaryRow(
            label: 'Shipping',
            value: isFree ? 'Free' : Formatters.money(summary.shipping),
            valueColor: isFree ? AppColors.success : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1),
          ),
          CartSummaryRow(
            label: 'Total',
            value: Formatters.money(summary.total),
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
