import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/veyra_logo.dart';

class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final padding = context.pagePadding + 4;
    final topInset = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      color: AppColors.heroBackground,
      padding: EdgeInsets.fromLTRB(padding, topInset + 24, padding, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VeyraLogo(),
          const SizedBox(height: 32),
          Text('VEYRA SHOP', style: styles.overline),
          const SizedBox(height: 8),
          Text('Everything you love, in one simple place.', style: styles.headline),
          const SizedBox(height: 10),
          Text(
            'Browse, save favorites and shop from every category.',
            style: styles.bodyMuted,
          ),
        ],
      ),
    );
  }
}