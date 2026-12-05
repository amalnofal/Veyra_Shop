import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/orders_state.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My orders')),
      body: SafeArea(
        child: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) => _body(context, state),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, OrdersState state) {
    switch (state.status) {
      case ListStatus.initial:
      case ListStatus.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      case ListStatus.failure:
        return ErrorState(
          message: "We couldn't load your orders. Please try again.",
          onRetry: context.read<OrdersCubit>().retry,
        );
      case ListStatus.success:
        if (state.orders.isEmpty) {
          return EmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'No orders yet',
            message: 'Your orders will show up here once you place one.',
            actionLabel: 'Start shopping',
            onAction: () => context.go(AppRoutes.home),
          );
        }
        final padding = context.pagePadding;
        return ListView.separated(
          padding: EdgeInsets.fromLTRB(padding, 12, padding, 24),
          itemCount: state.orders.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (_, index) {
            final order = state.orders[index];
            return OrderCard(key: ValueKey(order.id), order: order);
          },
        );
    }
  }
}
