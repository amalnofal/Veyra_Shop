import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key, this.itemCount});

  /// Null while the bag is still loading.
  final int? itemCount;

  String get _caption {
    final count = itemCount;
    if (count == null || count == 0) return 'Your selection, ready when you are.';
    return count == 1 ? '1 item' : '$count items';
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final padding = context.pagePadding;

    return Padding(
      padding: EdgeInsets.fromLTRB(padding, 20, padding, 12),
      child: Column(
        children: [
          Text('YOUR BAG', style: styles.overline),
          const SizedBox(height: 6),
          Text(
            'Shopping bag',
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
