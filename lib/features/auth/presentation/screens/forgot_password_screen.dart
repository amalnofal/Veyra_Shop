import 'package:material_ui/material_ui.dart';

import '../widgets/auth_layout.dart';
import '../widgets/forgot_password_form.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthLayout(child: ForgotPasswordForm());
  }
}