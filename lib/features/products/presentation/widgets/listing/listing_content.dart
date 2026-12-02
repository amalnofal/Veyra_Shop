import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/widgets/empty_state.dart';
import '../../cubit/product_list_cubit.dart';
import '../../cubit/product_list_state.dart';
import '../common/product_sliver_grid.dart';
import 'filter_sheet.dart';
import 'listing_header.dart';
import 'listing_toolbar.dart';
import 'load_more_footer.dart';

class ListingContent extends StatelessWidget {
  const ListingContent({super.key, required this.title, required this.state});

  final String title;
  final ProductListState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductListCubit>();
    final products = state.visibleProducts;

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 400) cubit.loadMore();
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ListingHeader(
              title: title,
              count: state.hasPriceFilter ? products.length : state.total,
            ),
          ),
          SliverToBoxAdapter(
            child: ListingToolbar(
              sortLabel: state.sort.label,
              filtersActive: state.hasActiveFilters,
              onTap: () => showFilterSheet(context),
            ),
          ),
          if (products.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.search_off_rounded,
                title: 'No products found',
                message: state.hasPriceFilter
                    ? 'Try adjusting your price range.'
                    : 'Try choosing another category.',
                actionLabel: state.hasPriceFilter ? 'Clear filters' : null,
                onAction: state.hasPriceFilter ? cubit.setPriceRange : null,
              ),
            )
          else
            ProductSliverGrid(products: products),
          SliverToBoxAdapter(
            child: LoadMoreFooter(
              isLoading: state.isLoadingMore,
              hasMore: state.hasMore,
              onLoadMore: cubit.loadMore,
            ),
          ),
        ],
      ),
    );
  }
}
