import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/addresses/domain/entities/address.dart';
import '../../features/admin/presentation/cubit/admin_cubit.dart';
import '../../features/admin/domain/entities/admin_order.dart';
import '../../features/admin/domain/repositories/admin_repository.dart';
import '../../features/admin/presentation/cubit/admin_order_details_cubit.dart';
import '../../features/admin/presentation/cubit/admin_orders_cubit.dart';
import '../../features/admin/presentation/cubit/admin_product_form_cubit.dart';
import '../../features/admin/presentation/cubit/admin_products_cubit.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/admin/presentation/screens/admin_order_details_screen.dart';
import '../../features/admin/presentation/screens/admin_orders_screen.dart';
import '../../features/admin/presentation/screens/admin_product_form_screen.dart';
import '../../features/admin/presentation/screens/admin_products_screen.dart';
import '../../features/addresses/presentation/cubit/addresses_cubit.dart';
import '../../features/addresses/presentation/screens/address_form_screen.dart';
import '../../features/addresses/presentation/screens/addresses_screen.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_form_cubit.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/cart/domain/entities/cart_line.dart';
import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/cart/presentation/cubit/cart_products_cubit.dart';
import '../../features/cart/presentation/screens/cart_screen.dart';
import '../../features/checkout/presentation/cubit/checkout_cubit.dart';
import '../../features/checkout/presentation/screens/checkout_screen.dart';
import '../../features/favorites/presentation/cubit/favorite_products_cubit.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/orders/presentation/cubit/orders_cubit.dart';
import '../../features/orders/presentation/screens/order_details_screen.dart';
import '../../features/orders/presentation/screens/orders_screen.dart';
import '../../features/products/domain/entities/product.dart';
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
import '../../features/profile/presentation/cubit/change_password_cubit.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/shell/presentation/screens/main_shell.dart';
import '../di/injection.dart';
import '../widgets/empty_state.dart';
import 'app_routes.dart';
import 'stream_refresh_notifier.dart';

final _rootKey = GlobalKey<NavigatorState>();

GoRouter createRouter(AuthCubit authCubit) {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppRoutes.home,
    refreshListenable: StreamRefreshNotifier(authCubit.stream),
    // Signed-out users only see the auth screens; signed-in users skip them.
    redirect: (context, state) {
      final signedIn = authCubit.state.isAuthenticated;
      final onAuthRoute = AppRoutes.authRoutes.contains(state.matchedLocation);

      if (!signedIn) return onAuthRoute ? null : AppRoutes.login;
      if (onAuthRoute) return AppRoutes.home;
      // The admin screens are only for admins (Firestore rules enforce it too).
      if (state.matchedLocation.startsWith(AppRoutes.admin) &&
          !sl<AdminCubit>().state) {
        return AppRoutes.home;
      }
      return null;
    },
    errorBuilder: (context, state) => Scaffold(
      body: SafeArea(
        child: EmptyState(
          icon: Icons.explore_off_outlined,
          title: 'Page not found',
          message: "We couldn't find what you were looking for.",
          actionLabel: 'Go home',
          onAction: () => context.go(AppRoutes.home),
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
                path: AppRoutes.home,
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
                builder: (context, state) => BlocProvider(
                  create: (_) => FavoriteProductsCubit(
                    sl<ProductRepository>(),
                    sl<FavoritesCubit>(),
                  ),
                  child: const FavoritesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => BlocProvider(
                  create: (_) => CartProductsCubit(
                    sl<ProductRepository>(),
                    sl<CartCubit>(),
                  ),
                  child: const CartScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Auth screens: each one gets its own form cubit.
      GoRoute(
        path: AppRoutes.login,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => AuthFormCubit(sl<AuthRepository>()),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => AuthFormCubit(sl<AuthRepository>()),
          child: const RegisterScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => AuthFormCubit(sl<AuthRepository>()),
          child: const ForgotPasswordScreen(),
        ),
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
      GoRoute(
        path: AppRoutes.addresses,
        parentNavigatorKey: _rootKey,
        // `?select=1` is used by checkout: tapping an address returns it.
        builder: (context, state) => AddressesScreen(
          selecting: state.uri.queryParameters['select'] == '1',
        ),
      ),
      GoRoute(
        path: AppRoutes.addressForm,
        parentNavigatorKey: _rootKey,
        builder: (context, state) =>
            AddressFormScreen(address: state.extra as Address?),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        parentNavigatorKey: _rootKey,
        // The bag lines are passed by the Cart screen (see `CartContent`).
        builder: (context, state) => BlocProvider(
          create: (_) => CheckoutCubit(
            sl<OrderRepository>(),
            sl<AddressesCubit>(),
            authCubit,
            lines: state.extra as List<CartLine>? ?? const [],
          ),
          child: const CheckoutScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.orders,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              OrdersCubit(sl<OrderRepository>(), authCubit.state.user?.uid),
          child: const OrdersScreen(),
        ),
      ),
      GoRoute(
        path: '/orders/:id',
        parentNavigatorKey: _rootKey,
        // The order is passed by the screen that opens this one.
        builder: (context, state) =>
            OrderDetailsScreen(order: state.extra as Order?),
      ),
      GoRoute(
        path: AppRoutes.changePassword,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<ChangePasswordCubit>(),
          child: const ChangePasswordScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.admin,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.adminProducts,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<AdminProductsCubit>()..load(),
          child: const AdminProductsScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.adminProductForm,
        parentNavigatorKey: _rootKey,
        // The product being edited is passed by the list; null means add.
        builder: (context, state) => BlocProvider(
          create: (_) => sl<AdminProductFormCubit>()..loadCategories(),
          child: AdminProductFormScreen(product: state.extra as Product?),
        ),
      ),
      GoRoute(
        path: AppRoutes.adminOrders,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => BlocProvider(
          create: (_) => AdminOrdersCubit(sl<AdminRepository>()),
          child: const AdminOrdersScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.adminOrderDetails,
        parentNavigatorKey: _rootKey,
        // The order is passed by the list; without it there is nothing to show.
        redirect: (context, state) =>
            state.extra is AdminOrder ? null : AppRoutes.adminOrders,
        builder: (context, state) => BlocProvider(
          create: (_) => AdminOrderDetailsCubit(
            sl<AdminRepository>(),
            state.extra as AdminOrder,
          ),
          child: const AdminOrderDetailsScreen(),
        ),
      ),
    ],
  );
}