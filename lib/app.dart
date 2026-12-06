import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_scroll_behavior.dart';
import 'core/theme/app_theme.dart';
import 'features/addresses/presentation/cubit/addresses_cubit.dart';
import 'features/admin/presentation/cubit/admin_cubit.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/favorites/presentation/cubit/favorites_cubit.dart';

class VeyraShop extends StatefulWidget {
  const VeyraShop({super.key});

  @override
  State<VeyraShop> createState() => _VeyraAppState();
}

class _VeyraAppState extends State<VeyraShop> {
  late final GoRouter _router = createRouter(sl<AuthCubit>());

  @override
  Widget build(BuildContext context) {
    // Session, admin role, favorites, cart and addresses live for the whole app, so they are provided, not created.
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthCubit>()),
        BlocProvider.value(value: sl<FavoritesCubit>()),
        BlocProvider.value(value: sl<CartCubit>()),
        BlocProvider.value(value: sl<AddressesCubit>()),
        BlocProvider.value(value: sl<AdminCubit>()),
      ],
      child: MaterialApp.router(
        title: 'VEYRA SHOP',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        scrollBehavior: const AppScrollBehavior(),
        routerConfig: _router,
        builder: (context, child) {
          return MediaQuery.withClampedTextScaling(
            minScaleFactor: 0.9,
            maxScaleFactor: 1.3,
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
