import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/widgets/auth_text_field.dart';
import '../../domain/entities/address.dart';
import '../cubit/addresses_cubit.dart';

/// Add or edit form. Saving is fire and forget (see `AddressesCubit`),
/// so the screen closes at once and the list updates from Firestore.
class AddressForm extends StatefulWidget {
  const AddressForm({super.key, this.address});

  /// The address being edited, or null to add a new one.
  final Address? address;

  @override
  State<AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<AddressForm> {
  final _formKey = GlobalKey<FormState>();
  // Errors appear after the first failed submit, not while typing.
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _street;
  late final TextEditingController _city;
  late final TextEditingController _notes;
  bool _makeDefault = false;

  bool get _isEditing => widget.address != null;

  @override
  void initState() {
    super.initState();
    final address = widget.address;
    final accountName = context.read<AuthCubit>().state.user?.name;
    _name = TextEditingController(text: address?.fullName ?? accountName ?? '');
    _phone = TextEditingController(text: address?.phone ?? '');
    _street = TextEditingController(text: address?.street ?? '');
    _city = TextEditingController(text: address?.city ?? '');
    _notes = TextEditingController(text: address?.notes ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _street.dispose();
    _city.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }

    final existing = widget.address;
    context.read<AddressesCubit>().save(
      Address(
        id: existing?.id ?? '',
        fullName: _name.text.trim(),
        phone: _phone.text.trim(),
        street: _street.text.trim(),
        city: _city.text.trim(),
        notes: _notes.text.trim(),
        isDefault: (existing?.isDefault ?? false) || _makeDefault,
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final state = context.watch<AddressesCubit>().state;
    final existing = widget.address;

    // The first address is always the default, and the current default can
    // only be replaced by choosing another one, so no switch in those cases.
    final hasOthers = state.items.any((a) => a.id != existing?.id);
    final isCurrentDefault =
        existing != null && state.defaultAddress?.id == existing.id;
    final canChooseDefault = hasOthers && !isCurrentDefault;

    return Form(
      key: _formKey,
      autovalidateMode: _autovalidate,
      child: AutofillGroup(
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            AuthTextField(
              controller: _name,
              label: 'Full name',
              hint: 'Who receives the order',
              validator: Validators.name,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
            ),
            const SizedBox(height: 16),
            AuthTextField(
              controller: _phone,
              label: 'Phone number',
              hint: '+20 100 000 0000',
              validator: Validators.phone,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
            ),
            const SizedBox(height: 16),
            AuthTextField(
              controller: _street,
              label: 'Street address',
              hint: 'Street, building, apartment',
              validator: Validators.required('Please enter your street address'),
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.streetAddressLine1],
            ),
            const SizedBox(height: 16),
            AuthTextField(
              controller: _city,
              label: 'City',
              hint: 'Enter your city',
              validator: Validators.required(
                'Please enter your city',
                minLength: 2,
              ),
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.addressCity],
            ),
            const SizedBox(height: 16),
            AuthTextField(
              controller: _notes,
              label: 'Delivery notes (optional)',
              hint: 'Landmark, floor, delivery instructions',
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
            ),
            if (canChooseDefault) ...[
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Set as default address', style: styles.subtitle),
                value: _makeDefault,
                onChanged: (value) => setState(() => _makeDefault = value),
              ),
            ],
            const SizedBox(height: 24),
            PrimaryButton(
              label: _isEditing ? 'Save changes' : 'Save address',
              icon: Icons.check_rounded,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
