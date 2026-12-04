import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/addresses_cubit.dart';
import '../cubit/addresses_state.dart';
import '../widgets/address_list.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key, this.selecting = false});

  /// True when opened from checkout to pick the delivery address.
  final bool selecting;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selecting ? 'Delivery address' : 'My addresses'),
      ),
      body: SafeArea(
        child: BlocBuilder<AddressesCubit, AddressesState>(
          builder: (context, state) => _body(context, state),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AddressesState state) {
    switch (state.status) {
      case ListStatus.initial:
      case ListStatus.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      case ListStatus.failure:
        return ErrorState(
          message: "We couldn't load your addresses. Please try again.",
          onRetry: context.read<AddressesCubit>().retry,
        );
      case ListStatus.success:
        if (state.items.isEmpty) {
          return EmptyState(
            icon: Icons.location_on_outlined,
            title: 'No addresses yet',
            message: 'Add a delivery address to check out faster.',
            actionLabel: 'Add address',
            onAction: () => context.push(AppRoutes.addressForm),
          );
        }
        return AddressList(state: state, selecting: selecting);
    }
  }
}
