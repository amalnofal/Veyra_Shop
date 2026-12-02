import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class VeyraLogo extends StatelessWidget {
  const VeyraLogo({super.key, this.size = 38});

  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/app_icon.png',
          width: size,
          height: size,
          filterQuality: FilterQuality.high,
        ),
        const SizedBox(width: 10),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'VEYRA',
              style: context.textStyles.logoTitle.copyWith(color: color),
            ),
            Text(
              'SHOP',
              style: context.textStyles.logoCaption.copyWith(
                color: color.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
