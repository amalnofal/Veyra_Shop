import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/product_sort.dart';

class SortOptions extends StatelessWidget {
  const SortOptions({super.key, required this.selected, required this.onChanged});

  final ProductSort selected;
  final ValueChanged<ProductSort> onChanged;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in ProductSort.values)
          ChoiceChip(
            label: Text(option.label),
            selected: selected == option,
            showCheckmark: false,
            selectedColor: AppColors.primarySoft,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: selected == option ? AppColors.primary : AppColors.border,
            ),
            labelStyle: styles.labelStrong.copyWith(
              color: selected == option ? AppColors.primary : AppColors.text,
            ),
            onSelected: (_) => onChanged(option),
          ),
      ],
    );
  }
}
