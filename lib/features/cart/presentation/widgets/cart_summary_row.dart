import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CartSummaryRow extends StatelessWidget {
  const CartSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal ? styles.subtitle : styles.bodyMuted.copyWith(height: 1),
        ),
        Text(
          value,
          style: (isTotal ? styles.priceLarge.copyWith(fontSize: 20) : styles.price)
              .copyWith(color: valueColor ?? AppColors.text),
        ),
      ],
    );
  }
}
