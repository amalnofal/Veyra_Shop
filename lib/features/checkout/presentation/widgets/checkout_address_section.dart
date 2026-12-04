import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../addresses/domain/entities/address.dart';
import '../cubit/checkout_cubit.dart';
import 'checkout_section.dart';

/// The delivery address of the order, with a way to change or add one.
class CheckoutAddressSection extends StatelessWidget {
  const CheckoutAddressSection({
    super.key,
    required this.address,
    required this.isLoading,
  });

  /// The resolved address, or null when the user has none yet.
  final Address? address;
  final bool isLoading;

  Future<void> _change(BuildContext context) async {
    final cubit = context.read<CheckoutCubit>();
    final picked = await context.push<Address>('${AppRoutes.addresses}?select=1');
    if (picked != null) cubit.selectAddress(picked.id);
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final address = this.address;

    return CheckoutSection(
      title: 'Delivery address',
      action: address == null
          ? null
          : TextButton(
              style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
              onPressed: () => _change(context),
              child: const Text('Change'),
            ),
      child: _content(context, styles, address),
    );
  }

  Widget _content(BuildContext context, AppTextStyles styles, Address? address) {
    if (isLoading) {
      return const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (address == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add a delivery address to continue.', style: styles.bodyMuted),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.push(AppRoutes.addressForm),
            child: const Text('Add address'),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(address.fullName, style: styles.subtitle),
        const SizedBox(height: 4),
        Text(address.phone, style: styles.caption),
        const SizedBox(height: 6),
        Text(address.line, style: styles.body),
        if (address.notes.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(address.notes, style: styles.caption),
        ],
      ],
    );
  }
}
