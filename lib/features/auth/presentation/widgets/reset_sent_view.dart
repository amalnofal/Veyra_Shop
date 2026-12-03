import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';

class ResetSentView extends StatelessWidget {
  const ResetSentView({super.key, required this.email, required this.onBack});

  final String email;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppColors.successSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 30,
              color: AppColors.success,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Check your email',
          textAlign: TextAlign.center,
          style: styles.title,
        ),
        const SizedBox(height: 8),
        Text(
          'We sent a password reset link to $email.',
          textAlign: TextAlign.center,
          style: styles.bodyMuted,
        ),
        const SizedBox(height: 24),
        PrimaryButton(label: 'Back to sign in', onPressed: onBack),
      ],
    );
  }
}
