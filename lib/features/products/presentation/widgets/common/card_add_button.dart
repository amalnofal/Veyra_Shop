import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

class CardAddButton extends StatelessWidget {
  const CardAddButton({super.key, required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: enabled ? AppColors.primary : AppColors.disabled,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: enabled ? onTap : null,
        child: const SizedBox(
          width: 32,
          height: 32,
          child: Icon(Icons.add_rounded, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}
