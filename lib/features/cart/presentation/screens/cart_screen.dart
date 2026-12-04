import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/cart_products_cubit.dart';
import '../cubit/cart_products_state.dart';
import '../widgets/cart_content.dart';
import '../widgets/cart_header.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<CartProductsCubit, CartProductsState>(
          builder: (context, state) {
            final isReady = state.status == ListStatus.success;

            return Column(
              children: [
                CartHeader(
                  itemCount: isReady ? state.summary.itemCount : null,
                ),
                Expanded(child: _body(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, CartProductsState state) {
    switch (state.status) {
      case ListStatus.initial:
      case ListStatus.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      case ListStatus.failure:
        return ErrorState(
          message: "We couldn't load your bag. Please try again.",
          onRetry: context.read<CartProductsCubit>().retry,
        );
      case ListStatus.success:
        if (state.lines.isEmpty) {
          return EmptyState(
            icon: Icons.shopping_bag_outlined,
            title: 'Your bag is empty',
            message: 'Pieces you add will wait for you here.',
            actionLabel: 'Start shopping',
            onAction: () => context.go(AppRoutes.home),
          );
        }
        return CartContent(state: state);
    }
  }
}
