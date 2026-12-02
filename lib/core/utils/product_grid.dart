import 'package:material_ui/material_ui.dart';

import 'responsive.dart';

const _columns = 2;
const _spacing = 10.0;

/// Card width for the product grid on the current screen.
double productCardWidth(BuildContext context) =>
    (context.screenWidth - context.pagePadding * 2 - _spacing * (_columns - 1)) /
    _columns;

/// A square image plus an info block that grows with the text size.
double productCardHeight(double cardWidth, double contentScale) =>
    cardWidth + 40 + 85 * contentScale;

SliverGridDelegate productGridDelegate(BuildContext context) {
  return SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: _columns,
    mainAxisSpacing: 12,
    crossAxisSpacing: _spacing,
    mainAxisExtent: productCardHeight(
      productCardWidth(context),
      context.contentScale,
    ),
  );
}
