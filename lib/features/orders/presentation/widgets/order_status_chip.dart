import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/order_status.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (foreground, background) = switch (status) {
      OrderStatus.processing => (AppColors.primary, AppColors.primarySoft),
      OrderStatus.shipped => (const Color(0xFFB7791F), const Color(0xFFFEF3C7)),
      OrderStatus.delivered => (AppColors.success, AppColors.successSoft),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status.label,
        style: context.textStyles.labelStrong.copyWith(
          color: foreground,
          fontSize: 11,
        ),
      ),
    );
  }
}
