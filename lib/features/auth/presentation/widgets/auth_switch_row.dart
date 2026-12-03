import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';

/// "New to Veyra? Create account" style link between login and register.
class AuthSwitchRow extends StatelessWidget {
  const AuthSwitchRow({
    super.key,
    required this.text,
    required this.actionLabel,
    required this.onTap,
  });

  final String text;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(text, style: context.textStyles.caption),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}
