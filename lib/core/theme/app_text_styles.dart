import 'package:material_ui/material_ui.dart';

import '../utils/responsive.dart';
import 'app_colors.dart';

/// All text styles of the app. Sizes follow `context.fontFactor`.
/// Use `context.textStyles.title`, or `.copyWith(...)` for variations.
class AppTextStyles {
  const AppTextStyles(this.factor);

  final double factor;

  TextStyle _style(
    double size,
    FontWeight weight, {
    Color color = AppColors.text,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontSize: size * factor,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      decoration: decoration,
    );
  }

  // Headings
  TextStyle get headline => _style(28, FontWeight.w800, letterSpacing: -0.8);
  TextStyle get display =>
      _style(26, FontWeight.w800, height: 1.15, letterSpacing: -0.6);
  TextStyle get title => _style(22, FontWeight.w700, letterSpacing: -0.4);
  TextStyle get subtitle => _style(14, FontWeight.w700);
  TextStyle get overline =>
      _style(11, FontWeight.w700, color: AppColors.primary, letterSpacing: 0.8);

  // Body
  TextStyle get body => _style(13, FontWeight.w400, height: 1.5);
  TextStyle get bodyMuted =>
      _style(13, FontWeight.w400, color: AppColors.muted, height: 1.6);
  TextStyle get caption => _style(12, FontWeight.w400, color: AppColors.muted);
  TextStyle get label => _style(12, FontWeight.w600, color: AppColors.muted);
  TextStyle get labelStrong => _style(12, FontWeight.w700);
  TextStyle get small =>
      _style(11, FontWeight.w400, color: AppColors.mutedLight);

  // Controls
  TextStyle get input => _style(14, FontWeight.w400);
  TextStyle get quantity => _style(14, FontWeight.w600);
  TextStyle get navLabel => _style(11, FontWeight.w500);
  TextStyle get badge =>
      _style(11, FontWeight.w700, color: const Color(0xFFFFFFFF));

  // Product
  TextStyle get cardTitle => _style(13, FontWeight.w600, height: 1.35);
  TextStyle get price => _style(14, FontWeight.w700);
  TextStyle get priceOld => _style(
    11,
    FontWeight.w400,
    color: AppColors.priceOld,
    decoration: TextDecoration.lineThrough,
  );
  TextStyle get priceLarge => _style(24, FontWeight.w800);
  TextStyle get priceOldLarge => _style(
    13,
    FontWeight.w400,
    color: AppColors.priceOld,
    decoration: TextDecoration.lineThrough,
  );

  // Logo
  TextStyle get logoTitle =>
      _style(18, FontWeight.w800, height: 1, letterSpacing: 1.5);
  TextStyle get logoCaption =>
      _style(9, FontWeight.w600, height: 1, letterSpacing: 3);
}

extension AppTextStylesContext on BuildContext {
  AppTextStyles get textStyles => AppTextStyles(fontFactor);
}
