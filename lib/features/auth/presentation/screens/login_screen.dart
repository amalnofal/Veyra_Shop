import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../widgets/auth_heading.dart';
import '../widgets/auth_layout.dart';
import '../widgets/auth_switch_row.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthHeading(
            label: 'WELCOME BACK',
            title: 'Sign in to Veyra',
            subtitle: 'Enter your details to continue shopping.',
          ),
          const SizedBox(height: 24),
          const LoginForm(),
          const SizedBox(height: 16),
          AuthSwitchRow(
            text: 'New to Veyra?',
            actionLabel: 'Create account',
            onTap: () => context.go(AppRoutes.register),
          ),
        ],
      ),
    );
  }
}