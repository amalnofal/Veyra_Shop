import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';

class CategoriesHeader extends StatelessWidget {
  const CategoriesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final padding = context.pagePadding;

    return Padding(
      padding: EdgeInsets.fromLTRB(padding, 20, padding, 20),
      child: Column(
        children: [
          Text('DISCOVER', style: styles.overline),
          const SizedBox(height: 6),
          Text(
            'Shop all categories',
            textAlign: TextAlign.center,
            style: styles.headline,
          ),
          const SizedBox(height: 6),
          Text(
            'Everything you love, thoughtfully organized.',
            textAlign: TextAlign.center,
            style: styles.caption,
          ),
        ],
      ),
    );
  }
}
