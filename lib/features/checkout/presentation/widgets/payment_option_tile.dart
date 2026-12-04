import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../orders/domain/entities/payment_method.dart';

/// One selectable demo payment method.
class PaymentOptionTile extends StatelessWidget {
  const PaymentOptionTile({
    super.key,
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final PaymentMethod method;
  final bool selected;

  /// Null disables the tile (while the order is being placed).
  final VoidCallback? onTap;

  IconData get _icon => switch (method) {
    PaymentMethod.cashOnDelivery => Icons.payments_outlined,
    PaymentMethod.card => Icons.credit_card_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Material(
      color: selected ? AppColors.primarySoft : AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 22,
                color: selected ? AppColors.primary : AppColors.mutedLight,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(method.label, style: styles.subtitle),
                    const SizedBox(height: 2),
                    Text(method.description, style: styles.caption),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(_icon, size: 22, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
