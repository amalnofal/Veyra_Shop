import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_grid.dart';
import '../../../../core/widgets/veyra_logo.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../cubit/list_status.dart';
import '../widgets/home/home_content.dart';
import '../widgets/home/home_search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(padding, 12, padding, 0),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: VeyraLogo(),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(padding, 14, padding, 16),
              child: HomeSearchBar(onTap: () => context.push('/search')),
            ),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  switch (state.status) {
                    case ListStatus.initial:
                    case ListStatus.loading:
                      return const LoadingGrid();
                    case ListStatus.failure:
                      return ErrorState(
                        message:
                            state.error ??
                            "We couldn't load the collection. Please try again.",
                        onRetry: context.read<HomeCubit>().load,
                      );
                    case ListStatus.success:
                      return HomeContent(state: state);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
