import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';

class AuthHeading extends StatelessWidget {
  const AuthHeading({
    super.key,
    required this.label,
    required this.title,
    required this.subtitle,
  });

  final String label;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: styles.overline),
        const SizedBox(height: 6),
        Text(title, style: styles.title),
        const SizedBox(height: 6),
        Text(subtitle, style: styles.bodyMuted),
      ],
    );
  }
}
