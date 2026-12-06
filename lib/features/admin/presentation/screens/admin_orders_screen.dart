import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/admin_orders_cubit.dart';
import '../cubit/admin_orders_state.dart';
import '../widgets/admin_order_card.dart';
import '../widgets/admin_order_filter_bar.dart';

class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: SafeArea(
        child: BlocBuilder<AdminOrdersCubit, AdminOrdersState>(
          builder: (context, state) => _body(context, state),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AdminOrdersState state) {
    final cubit = context.read<AdminOrdersCubit>();

    switch (state.status) {
      case ListStatus.initial:
      case ListStatus.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      case ListStatus.failure:
        return ErrorState(
          message: "We couldn't load the orders. Please try again.",
          onRetry: cubit.retry,
        );
      case ListStatus.success:
        if (state.orders.isEmpty) {
          return const EmptyState(
            icon: Icons.inventory_2_outlined,
            title: 'No orders yet',
            message: 'Orders placed by customers will show up here.',
          );
        }
        final visible = state.visible;
        final padding = context.pagePadding;
        return Column(
          children: [
            const SizedBox(height: 12),
            AdminOrderFilterBar(state: state, onChanged: cubit.setFilter),
            Expanded(
              child: visible.isEmpty
                  ? const EmptyState(
                      icon: Icons.inventory_2_outlined,
                      title: 'Nothing here',
                      message: 'No orders have this status.',
                    )
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(padding, 12, padding, 24),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, index) {
                        final item = visible[index];
                        return AdminOrderCard(
                          key: ValueKey(item.order.id),
                          adminOrder: item,
                        );
                      },
                    ),
            ),
          ],
        );
    }
  }
}
