import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snack_bar.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/cubit/form_status.dart';
import '../../../auth/presentation/widgets/auth_error_banner.dart';
import '../../../auth/presentation/widgets/auth_text_field.dart';
import '../cubit/edit_name_cubit.dart';
import '../cubit/profile_form_state.dart';

Future<void> showEditNameSheet(BuildContext context, String currentName) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => BlocProvider(
      create: (_) => sl<EditNameCubit>(),
      child: EditNameSheet(currentName: currentName),
    ),
  );
}

/// Bottom sheet opened by the pencil next to the name on the Profile tab.
class EditNameSheet extends StatefulWidget {
  const EditNameSheet({super.key, required this.currentName});

  final String currentName;

  @override
  State<EditNameSheet> createState() => _EditNameSheetState();
}

class _EditNameSheetState extends State<EditNameSheet> {
  final _formKey = GlobalKey<FormState>();
  // Errors appear after the first failed submit, not while typing.
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;
  late final TextEditingController _name = TextEditingController(
    text: widget.currentName,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }
    context.read<EditNameCubit>().save(_name.text);
  }

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return BlocConsumer<EditNameCubit, ProfileFormState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == FormStatus.success,
      listener: (context, state) {
        AppSnackBar.show(context, 'Name updated');
        Navigator.of(context).pop();
      },
      builder: (context, state) {
        final error = state.error;

        return Padding(
          // Keeps the field and button above the keyboard.
          padding: EdgeInsets.fromLTRB(
            padding,
            20,
            padding,
            20 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Form(
            key: _formKey,
            autovalidateMode: _autovalidate,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Edit name', style: context.textStyles.title),
                  const SizedBox(height: 16),
                  if (state.status == FormStatus.failure && error != null)
                    AuthErrorBanner(message: error),
                  AuthTextField(
                    controller: _name,
                    label: 'Full name',
                    hint: 'Enter your full name',
                    validator: Validators.name,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.name],
                    enabled: !state.isSubmitting,
                    onSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(
                    label: 'Save changes',
                    isLoading: state.isSubmitting,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
