import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_snack_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../cubit/admin_products_cubit.dart';
import '../cubit/admin_products_state.dart';
import '../widgets/admin_products_list.dart';
import '../widgets/delete_product_dialog.dart';

class AdminProductsScreen extends StatelessWidget {
  const AdminProductsScreen({super.key});

  /// The form returns true after a save, then the list reloads.
  Future<void> _openForm(BuildContext context, [Product? product]) async {
    final cubit = context.read<AdminProductsCubit>();
    final saved = await context.push<bool>(
      AppRoutes.adminProductForm,
      extra: product,
    );
    if (saved == true) cubit.refresh();
  }

  Future<void> _delete(BuildContext context, Product product) async {
    final cubit = context.read<AdminProductsCubit>();
    if (!await confirmDeleteProduct(context, product)) return;

    final error = await cubit.delete(product);
    if (context.mounted) {
      AppSnackBar.show(context, error ?? 'Product deleted');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminProductsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add product'),
      ),
      body: SafeArea(
        child: BlocBuilder<AdminProductsCubit, AdminProductsState>(
          builder: (context, state) {
            switch (state.status) {
              case ListStatus.initial:
              case ListStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case ListStatus.failure:
                return ErrorState(
                  message: state.error ?? 'Please try again.',
                  onRetry: cubit.load,
                );
              case ListStatus.success:
                if (state.products.isEmpty) {
                  return const EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: 'No products yet',
                    message:
                        'Products you add appear here and in the shop. '
                        'DummyJSON products are read-only.',
                  );
                }
                return AdminProductsList(
                  products: state.products,
                  onRefresh: cubit.refresh,
                  onEdit: (product) => _openForm(context, product),
                  onDelete: (product) => _delete(context, product),
                );
            }
          },
        ),
      ),
    );
  }
}
