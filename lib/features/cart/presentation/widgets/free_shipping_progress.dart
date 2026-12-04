import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/cart_summary.dart';

/// Tells how far the bag is from free shipping.
class FreeShippingProgress extends StatelessWidget {
  const FreeShippingProgress({super.key, required this.summary});

  final CartSummary summary;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final unlocked = summary.hasFreeShipping;
    final color = unlocked ? AppColors.success : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          unlocked
              ? "You've unlocked free shipping"
              : 'Add ${Formatters.money(summary.amountToFreeShipping)} more for free shipping',
          style: styles.labelStrong.copyWith(
            color: unlocked ? AppColors.success : AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: summary.freeShippingProgress,
            minHeight: 5,
            color: color,
            backgroundColor: AppColors.primaryTint,
          ),
        ),
      ],
    );
  }
}
