import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../products/domain/entities/category.dart';
import '../../../products/presentation/cubit/list_status.dart';

/// The category picker. While the categories load (or fail to) it shows a
/// short message instead, so the form never waits on them.
class CategoryDropdown extends StatelessWidget {
  const CategoryDropdown({
    super.key,
    required this.categories,
    required this.status,
    required this.selected,
    required this.onChanged,
    required this.onRetry,
    this.enabled = true,
  });

  final List<ProductCategory> categories;
  final ListStatus status;
  final String? selected;
  final ValueChanged<String?> onChanged;
  final VoidCallback onRetry;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category', style: styles.labelStrong),
        const SizedBox(height: 7),
        if (status == ListStatus.success)
          DropdownButtonFormField<String>(
            initialValue: categories.any((c) => c.slug == selected)
                ? selected
                : null,
            isExpanded: true,
            dropdownColor: AppColors.surface,
            style: styles.input,
            decoration: const InputDecoration(hintText: 'Choose a category'),
            validator: (value) => value == null ? 'Choose a category' : null,
            onChanged: enabled ? onChanged : null,
            items: [
              for (final category in categories)
                DropdownMenuItem(
                  value: category.slug,
                  child: Text(category.name, overflow: TextOverflow.ellipsis),
                ),
            ],
          )
        else if (status == ListStatus.failure)
          Row(
            children: [
              Expanded(
                child: Text(
                  "Couldn't load the categories.",
                  style: styles.bodyMuted,
                ),
              ),
              TextButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          )
        else
          Text('Loading categories...', style: styles.bodyMuted),
      ],
    );
  }
}
