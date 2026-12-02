import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_grid.dart';
import '../cubit/categories_cubit.dart';
import '../cubit/categories_state.dart';
import '../cubit/list_status.dart';
import '../widgets/categories/categories_header.dart';
import '../widgets/categories/category_grid.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const CategoriesHeader(),
            Expanded(
              child: BlocBuilder<CategoriesCubit, CategoriesState>(
                builder: (context, state) {
                  switch (state.status) {
                    case ListStatus.initial:
                    case ListStatus.loading:
                      return const LoadingGrid();
                    case ListStatus.failure:
                      return ErrorState(
                        message:
                            state.error ??
                            "We couldn't load the categories. Please try again.",
                        onRetry: context.read<CategoriesCubit>().load,
                      );
                    case ListStatus.success:
                      return CategoryGrid(state: state);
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
