import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';

class RecentSearches extends StatelessWidget {
  const RecentSearches({
    super.key,
    required this.terms,
    required this.onTapTerm,
    required this.onClearAll,
  });

  final List<String> terms;
  final ValueChanged<String> onTapTerm;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return ListView(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      children: [
        Row(
          children: [
            Expanded(child: Text('Recent searches', style: styles.subtitle)),
            TextButton(onPressed: onClearAll, child: const Text('Clear all')),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final term in terms)
              ActionChip(
                avatar: const Icon(Icons.history_rounded, size: 16),
                label: Text(term),
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.border),
                labelStyle: styles.caption.copyWith(color: AppColors.text),
                onPressed: () => onTapTerm(term),
              ),
          ],
        ),
      ],
    );
  }
}
