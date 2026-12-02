import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_grid.dart';
import '../cubit/list_status.dart';
import '../cubit/product_list_cubit.dart';
import '../cubit/product_list_state.dart';
import '../widgets/listing/listing_content.dart';

/// All products, or the products of one category.
class ListingScreen extends StatelessWidget {
  const ListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final slug = context.read<ProductListCubit>().state.categorySlug;
    final title = slug == null ? 'All products' : Formatters.slugToTitle(slug);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: BlocBuilder<ProductListCubit, ProductListState>(
        builder: (context, state) {
          final isLoading =
              state.status == ListStatus.initial ||
              state.status == ListStatus.loading;
          if (isLoading && state.products.isEmpty) return const LoadingGrid();

          if (state.status == ListStatus.failure) {
            return ErrorState(
              message: state.error ?? 'Please try again.',
              onRetry: context.read<ProductListCubit>().load,
            );
          }
          return ListingContent(title: title, state: state);
        },
      ),
    );
  }
}
