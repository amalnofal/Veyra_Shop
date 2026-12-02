import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';

class ListingToolbar extends StatelessWidget {
  const ListingToolbar({
    super.key,
    required this.sortLabel,
    required this.filtersActive,
    required this.onTap,
  });

  final String sortLabel;
  final bool filtersActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return Padding(
      padding: EdgeInsets.fromLTRB(padding, 4, padding, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              sortLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.caption,
            ),
          ),
          TextButton.icon(
            onPressed: onTap,
            icon: Badge(
              isLabelVisible: filtersActive,
              smallSize: 8,
              child: const Icon(Icons.tune_rounded, size: 18),
            ),
            label: const Text('Sort & filter'),
          ),
        ],
      ),
    );
  }
}
