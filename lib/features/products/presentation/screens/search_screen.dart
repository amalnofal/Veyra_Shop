import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_grid.dart';
import '../cubit/list_status.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';
import '../widgets/search/search_field.dart';
import '../widgets/search/search_idle_view.dart';
import '../widgets/search/search_results_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Every visit starts clean; recent searches are kept.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<SearchCubit>().clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search(String term) {
    FocusScope.of(context).unfocus();
    context.read<SearchCubit>().search(term);
  }

  void _clear() {
    _controller.clear();
    context.read<SearchCubit>().clear();
  }

  void _searchRecent(String term) {
    _controller.text = term;
    _search(term);
  }

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(padding, 16, padding, 12),
            child: SearchField(
              controller: _controller,
              onSubmitted: _search,
              onClear: _clear,
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                switch (state.status) {
                  case ListStatus.initial:
                    return SearchIdleView(
                      recent: state.recent,
                      onTapTerm: _searchRecent,
                      onClearAll: context.read<SearchCubit>().clearRecent,
                    );
                  case ListStatus.loading:
                    return const LoadingGrid();
                  case ListStatus.failure:
                    return ErrorState(
                      message: 'Search is unavailable right now.',
                      onRetry: () =>
                          context.read<SearchCubit>().search(state.query),
                    );
                  case ListStatus.success:
                    return SearchResultsView(state: state);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
