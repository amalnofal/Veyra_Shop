import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/addresses_state.dart';
import 'address_card.dart';

/// Saved addresses with an "Add new address" button pinned below.
/// When [selecting], tapping a card returns it to the previous screen
/// (used by checkout); otherwise tapping opens it for editing.
class AddressList extends StatelessWidget {
  const AddressList({super.key, required this.state, required this.selecting});

  final AddressesState state;
  final bool selecting;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;
    final defaultId = state.defaultAddress?.id;

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(padding, 12, padding, 16),
            itemCount: state.items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, index) {
              final address = state.items[index];
              return AddressCard(
                key: ValueKey(address.id),
                address: address,
                isDefault: address.id == defaultId,
                onTap: selecting
                    ? () => context.pop(address)
                    : () => context.push(AppRoutes.addressForm, extra: address),
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(padding, 4, padding, 14),
            child: PrimaryButton(
              label: 'Add new address',
              icon: Icons.add_rounded,
              onPressed: () => context.push(AppRoutes.addressForm),
            ),
          ),
        ),
      ],
    );
  }
}
