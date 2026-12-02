import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/product.dart';

class AvailabilityRow extends StatelessWidget {
  const AvailabilityRow({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final color = product.inStock ? AppColors.success : AppColors.danger;
    final status =
        product.availabilityStatus ??
        (product.inStock ? 'In Stock' : 'Unavailable');

    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            product.inStock ? '$status • ${product.stock} available' : status,
            style: context.textStyles.labelStrong.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
