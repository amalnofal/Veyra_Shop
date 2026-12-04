import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/empty_state.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/checkout_state.dart';
import '../widgets/checkout_body.dart';
import '../widgets/order_placed_view.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SafeArea(
        child: BlocBuilder<CheckoutCubit, CheckoutState>(
          builder: (context, state) {
            final order = state.order;
            if (state.status == CheckoutStatus.success && order != null) {
              return OrderPlacedView(order: order);
            }
            if (state.lines.isEmpty) {
              return EmptyState(
                icon: Icons.shopping_bag_outlined,
                title: 'Your bag is empty',
                message: 'Add a few pieces before checking out.',
                actionLabel: 'Start shopping',
                onAction: () => context.go(AppRoutes.home),
              );
            }
            return CheckoutBody(state: state);
          },
        ),
      ),
    );
  }
}
