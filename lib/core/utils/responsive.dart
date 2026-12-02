import 'package:material_ui/material_ui.dart';

/// Reference phone width the design is based on.
const _designWidth = 390.0;

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// The user's system font scale (already clamped in `VeyraShop`).
  double get textScale => MediaQuery.textScalerOf(this).scale(1);

  /// Slightly shrinks/grows text on small/large phones (0.9 - 1.1).
  double get fontFactor => (screenWidth / _designWidth).clamp(0.9, 1.1).toDouble();

  /// Total text growth, used to size cards so they never overflow.
  double get contentScale => textScale * fontFactor;

  double get pagePadding => screenWidth < 360 ? 12 : 16;
}
