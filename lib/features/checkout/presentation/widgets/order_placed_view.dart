import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../orders/domain/entities/order.dart';

/// Shown in place of the checkout once the order is saved.
class OrderPlacedView extends StatelessWidget {
  const OrderPlacedView({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.successSoft,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 36,
                color: AppColors.success,
              ),
            ),
            const SizedBox(height: 18),
            Text('Order placed', style: styles.title),
            const SizedBox(height: 6),
            Text(
              order.orderNumber,
              style: styles.subtitle.copyWith(color: AppColors.primary),
            ),
            const SizedBox(height: 10),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Text(
                'Thank you for shopping with VEYRA. This is a demo order, '
                'so no payment was taken.',
                textAlign: TextAlign.center,
                style: styles.bodyMuted,
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(200, 46)),
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Continue shopping'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              style: OutlinedButton.styleFrom(minimumSize: const Size(200, 46)),
              onPressed: () => context.push(
                AppRoutes.orderDetails(order.id),
                extra: order,
              ),
              child: const Text('View order'),
            ),
          ],
        ),
      ),
    );
  }
}
