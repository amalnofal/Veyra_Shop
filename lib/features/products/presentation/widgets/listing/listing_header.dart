import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';

class ListingHeader extends StatelessWidget {
  const ListingHeader({super.key, required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final padding = context.pagePadding;

    return Padding(
      padding: EdgeInsets.fromLTRB(padding, 20, padding, 8),
      child: Column(
        children: [
          Text(title, textAlign: TextAlign.center, style: styles.headline),
          const SizedBox(height: 4),
          Text('$count thoughtfully selected pieces', style: styles.caption),
        ],
      ),
    );
  }
}
