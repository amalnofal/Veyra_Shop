import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class QuantityStepButton extends StatelessWidget {
  const QuantityStepButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 22,
      child: SizedBox(
        width: 38,
        height: 44,
        child: Icon(
          icon,
          size: 18,
          color: onTap == null ? AppColors.mutedLight : AppColors.text,
        ),
      ),
    );
  }
}
