import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snack_bar.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/cubit/form_status.dart';
import '../../../auth/presentation/widgets/auth_error_banner.dart';
import '../../../auth/presentation/widgets/password_field.dart';
import '../cubit/change_password_cubit.dart';
import '../cubit/profile_form_state.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  // Errors appear after the first failed submit, not while typing.
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;
  final _current = TextEditingController();
  final _new = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }
    context.read<ChangePasswordCubit>().submit(
      currentPassword: _current.text,
      newPassword: _new.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordCubit, ProfileFormState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == FormStatus.success,
      listener: (context, state) {
        AppSnackBar.show(context, 'Password updated');
        context.pop();
      },
      builder: (context, state) {
        final enabled = !state.isSubmitting;
        final error = state.error;

        return Form(
          key: _formKey,
          autovalidateMode: _autovalidate,
          child: AutofillGroup(
            child: ListView(
              padding: EdgeInsets.all(context.pagePadding),
              keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                Text(
                  'Choose a secure password for your account.',
                  style: context.textStyles.caption,
                ),
                const SizedBox(height: 16),
                if (state.status == FormStatus.failure && error != null)
                  AuthErrorBanner(message: error),
                PasswordField(
                  controller: _current,
                  label: 'Current password',
                  hint: 'Enter your current password',
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.next,
                  enabled: enabled,
                ),
                const SizedBox(height: 16),
                PasswordField(
                  controller: _new,
                  label: 'New password',
                  autofillHints: const [AutofillHints.newPassword],
                  textInputAction: TextInputAction.done,
                  enabled: enabled,
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: 'Update password',
                  isLoading: state.isSubmitting,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
