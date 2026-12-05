import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// One dot and label of the order status timeline.
class OrderTimelineStep extends StatelessWidget {
  const OrderTimelineStep({
    super.key,
    required this.label,
    required this.reached,
  });

  final String label;
  final bool reached;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: reached ? AppColors.primary : AppColors.surface,
            border: Border.all(
              color: reached ? AppColors.primary : AppColors.border,
              width: 2,
            ),
          ),
          child: reached
              ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
              : null,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: styles.caption.copyWith(
            color: reached ? AppColors.text : AppColors.mutedLight,
            fontWeight: reached ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
