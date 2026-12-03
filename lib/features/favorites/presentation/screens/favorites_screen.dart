import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_grid.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/favorite_products_cubit.dart';
import '../cubit/favorite_products_state.dart';
import '../widgets/favorites_grid.dart';
import '../widgets/favorites_header.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<FavoriteProductsCubit, FavoriteProductsState>(
          builder: (context, state) {
            final isReady = state.status == ListStatus.success;

            return Column(
              children: [
                FavoritesHeader(count: isReady ? state.products.length : null),
                Expanded(child: _body(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, FavoriteProductsState state) {
    switch (state.status) {
      case ListStatus.initial:
      case ListStatus.loading:
        return const LoadingGrid();
      case ListStatus.failure:
        return ErrorState(
          message: "We couldn't load your saved pieces. Please try again.",
          onRetry: context.read<FavoriteProductsCubit>().retry,
        );
      case ListStatus.success:
        if (state.products.isEmpty) {
          return EmptyState(
            icon: Icons.favorite_border_rounded,
            title: 'No saved pieces yet',
            message: 'Tap the heart on any product to keep it here.',
            actionLabel: 'Start shopping',
            onAction: () => context.go(AppRoutes.home),
          );
        }
        return FavoritesGrid(products: state.products);
    }
  }
}