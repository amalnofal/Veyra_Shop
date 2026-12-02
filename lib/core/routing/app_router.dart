import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/presentation/cubit/categories_cubit.dart';
import '../../features/products/presentation/cubit/home_cubit.dart';
import '../../features/products/presentation/cubit/product_details_cubit.dart';
import '../../features/products/presentation/cubit/product_list_cubit.dart';
import '../../features/products/presentation/cubit/search_cubit.dart';
import '../../features/products/presentation/screens/categories_screen.dart';
import '../../features/products/presentation/screens/home_screen.dart';
import '../../features/products/presentation/screens/listing_screen.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';
import '../../features/products/presentation/screens/search_screen.dart';
import '../../features/shell/presentation/screens/coming_soon_screen.dart';
import '../../features/shell/presentation/screens/main_shell.dart';
import '../di/injection.dart';
import '../widgets/empty_state.dart';

final _rootKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/home',
    errorBuilder: (context, state) => Scaffold(
      body: SafeArea(
        child: EmptyState(
          icon: Icons.explore_off_outlined,
          title: 'Page not found',
          message: "We couldn't find what you were looking for.",
          actionLabel: 'Go home',
          onAction: () => context.go('/home'),
        ),
      ),
    ),
    routes: [
      // Main tabs: each branch keeps its own stack and state.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => BlocProvider(
                  create: (_) => HomeCubit(sl<ProductRepository>())..load(),
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/categories',
                builder: (context, state) => BlocProvider(
                  create: (_) =>
                      CategoriesCubit(sl<ProductRepository>())..load(),
                  child: const CategoriesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const ComingSoonScreen(
                  icon: Icons.favorite_border_rounded,
                  title: 'Saved pieces',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => const ComingSoonScreen(
                  icon: Icons.shopping_bag_outlined,
                  title: 'Shopping bag',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ComingSoonScreen(
                  icon: Icons.person_outline_rounded,
                  title: 'Your account',
                ),
              ),
            ],
          ),
        ],
      ),

      // Full-screen routes above the tabs (no bottom bar).
      GoRoute(
        path: '/products',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => ProductListCubit(
            sl<ProductRepository>(),
            categorySlug: state.uri.queryParameters['category'],
          )..load(),
          child: const ListingScreen(),
        ),
      ),
      GoRoute(
        path: '/search',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider.value(
          value: sl<SearchCubit>(),
          child: const SearchScreen(),
        ),
      ),
      GoRoute(
        path: '/product/:id',
        parentNavigatorKey: _rootKey,
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return BlocProvider(
            create: (_) =>
                ProductDetailsCubit(sl<ProductRepository>(), id)..load(),
            child: const ProductDetailsScreen(),
          );
        },
      ),
    ],
  );
}
