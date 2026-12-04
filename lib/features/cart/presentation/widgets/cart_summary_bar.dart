import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/cart_summary.dart';
import 'cart_summary_row.dart';
import 'free_shipping_progress.dart';

/// Totals and the checkout button, pinned under the list.
class CartSummaryBar extends StatelessWidget {
  const CartSummaryBar({
    super.key,
    required this.summary,
    required this.onCheckout,
  });

  final CartSummary summary;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Color(0x14172033),
            blurRadius: 14,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(padding, 14, padding, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FreeShippingProgress(summary: summary),
            const SizedBox(height: 14),
            CartSummaryRow(
              label: 'Subtotal',
              value: Formatters.money(summary.subtotal),
            ),
            const SizedBox(height: 8),
            CartSummaryRow(
              label: 'Shipping',
              value: summary.shipping == 0
                  ? 'Free'
                  : Formatters.money(summary.shipping),
              valueColor: summary.shipping == 0 ? AppColors.success : null,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(height: 1, color: AppColors.border),
            ),
            CartSummaryRow(
              label: 'Total',
              value: Formatters.money(summary.total),
              isTotal: true,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'Checkout',
                icon: Icons.arrow_forward_rounded,
                onPressed: onCheckout,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
