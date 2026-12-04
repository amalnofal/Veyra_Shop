import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../addresses/presentation/cubit/addresses_cubit.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/checkout_state.dart';
import 'checkout_address_section.dart';
import 'checkout_bottom_bar.dart';
import 'checkout_items_section.dart';
import 'checkout_payment_section.dart';
import 'checkout_summary_section.dart';

/// The checkout steps in one scrolling list, with Place order pinned below.
class CheckoutBody extends StatelessWidget {
  const CheckoutBody({super.key, required this.state});

  final CheckoutState state;

  @override
  Widget build(BuildContext context) {
    final addresses = context.watch<AddressesCubit>().state;
    final address = addresses.resolve(state.addressId);
    final cubit = context.read<CheckoutCubit>();
    final padding = context.pagePadding;
    const gap = SizedBox(height: 12);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(padding, 12, padding, 16),
            children: [
              CheckoutAddressSection(
                address: address,
                isLoading: addresses.status == ListStatus.loading,
              ),
              gap,
              CheckoutItemsSection(lines: state.lines),
              gap,
              CheckoutPaymentSection(
                selected: state.payment,
                enabled: !state.isPlacing,
                onSelected: cubit.selectPayment,
              ),
              gap,
              CheckoutSummarySection(summary: state.summary),
            ],
          ),
        ),
        CheckoutBottomBar(
          total: state.summary.total,
          canPlace: address != null,
          isPlacing: state.isPlacing,
          error: state.status == CheckoutStatus.failure ? state.error : null,
          onPlace: cubit.placeOrder,
        ),
      ],
    );
  }
}
