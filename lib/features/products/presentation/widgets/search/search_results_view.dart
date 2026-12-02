import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../../../core/widgets/empty_state.dart';
import '../../../../../core/widgets/loading_more_indicator.dart';
import '../../cubit/search_cubit.dart';
import '../../cubit/search_state.dart';
import '../common/product_sliver_grid.dart';

class SearchResultsView extends StatelessWidget {
  const SearchResultsView({super.key, required this.state});

  final SearchState state;

  @override
  Widget build(BuildContext context) {
    if (state.results.isEmpty) {
      return EmptyState(
        icon: Icons.search_off_rounded,
        title: 'No results found',
        message: 'Check the spelling or try a broader search term.',
        actionLabel: 'Explore all products',
        onAction: () => context.push('/products'),
      );
    }

    final styles = context.textStyles;
    final padding = context.pagePadding;

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 400) {
          context.read<SearchCubit>().loadMore();
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(padding, 4, padding, 14),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: '${state.total} results for '),
                    TextSpan(
                      text: '“${state.query}”',
                      style: styles.labelStrong.copyWith(
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
                style: styles.caption,
              ),
            ),
          ),
          ProductSliverGrid(products: state.results),
          SliverToBoxAdapter(
            child: state.isLoadingMore
                ? const LoadingMoreIndicator()
                : const SizedBox(height: 28),
          ),
        ],
      ),
    );
  }
}
