import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// The open-box icon from the design (Material has no matching one).
/// Takes its size and color from the surrounding `IconTheme`, like `Icon`.
class BoxIcon extends StatelessWidget {
  const BoxIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final size = theme.size ?? 24;
    final color = theme.color ?? AppColors.primary;
    return CustomPaint(size: Size.square(size), painter: _BoxPainter(color));
  }
}

/// Draws the 24x24 outline scaled to the widget size.
class _BoxPainter extends CustomPainter {
  const _BoxPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final lid = Path()
      ..moveTo(3, 7)
      ..lineTo(12, 3)
      ..lineTo(21, 7)
      ..lineTo(12, 11)
      ..close();
    final body = Path()
      ..moveTo(3, 7)
      ..lineTo(3, 17)
      ..lineTo(12, 21)
      ..lineTo(21, 17)
      ..lineTo(21, 7)
      ..moveTo(12, 11)
      ..lineTo(12, 21);

    canvas
      ..drawPath(lid, paint)
      ..drawPath(body, paint);
  }

  @override
  bool shouldRepaint(_BoxPainter oldDelegate) => oldDelegate.color != color;
}
