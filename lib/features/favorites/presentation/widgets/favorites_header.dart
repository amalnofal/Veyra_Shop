import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';

class FavoritesHeader extends StatelessWidget {
  const FavoritesHeader({super.key, this.count});

  /// Null while the list is still loading.
  final int? count;

  String get _caption {
    final count = this.count;
    if (count == null || count == 0) {
      return 'Everything you love, in one place.';
    }
    return count == 1 ? '1 piece you love' : '$count pieces you love';
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final padding = context.pagePadding;

    return Padding(
      padding: EdgeInsets.fromLTRB(padding, 20, padding, 12),
      child: Column(
        children: [
          Text('YOUR WISHLIST', style: styles.overline),
          const SizedBox(height: 6),
          Text(
            'Saved pieces',
            textAlign: TextAlign.center,
            style: styles.headline,
          ),
          const SizedBox(height: 6),
          Text(_caption, textAlign: TextAlign.center, style: styles.caption),
        ],
      ),
    );
  }
}
