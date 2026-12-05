import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_form_cubit.dart';
import '../cubit/auth_form_state.dart';
import '../cubit/form_status.dart';
import 'auth_error_banner.dart';
import 'auth_heading.dart';
import 'auth_text_field.dart';
import 'reset_sent_view.dart';

/// Heading, email form, and the "link sent" confirmation that replaces them.
class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  // Errors appear after the first failed submit, not while typing.
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }
    context.read<AuthFormCubit>().sendPasswordReset(_email.text);
  }

  void _backToLogin() => context.go(AppRoutes.login);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) {
        if (state.status == FormStatus.success) {
          return ResetSentView(email: _email.text.trim(), onBack: _backToLogin);
        }

        final enabled = !state.isSubmitting;
        final error = state.error;

        return Form(
          key: _formKey,
          autovalidateMode: _autovalidate,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeading(
                label: 'PASSWORD HELP',
                title: 'Reset your password',
                subtitle: "Enter your email and we'll send you a reset link.",
              ),
              const SizedBox(height: 24),
              if (error != null) AuthErrorBanner(message: error),
              AuthTextField(
                controller: _email,
                label: 'Email address',
                hint: 'name@example.com',
                validator: Validators.email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.email],
                enabled: enabled,
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Send reset link',
                icon: Icons.arrow_forward_rounded,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: enabled ? _backToLogin : null,
                  child: const Text('Back to sign in'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
