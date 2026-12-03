import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../widgets/auth_heading.dart';
import '../widgets/auth_layout.dart';
import '../widgets/auth_switch_row.dart';
import '../widgets/register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthHeading(
            label: 'CREATE YOUR ACCOUNT',
            title: 'Create an account',
            subtitle: 'It only takes a minute to get started.',
          ),
          const SizedBox(height: 24),
          const RegisterForm(),
          const SizedBox(height: 16),
          AuthSwitchRow(
            text: 'Already have an account?',
            actionLabel: 'Sign in',
            onTap: () => context.go(AppRoutes.login),
          ),
        ],
      ),
    );
  }
}