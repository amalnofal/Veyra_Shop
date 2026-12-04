import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../models/nav_item.dart';
import '../widgets/bottom_nav_bar.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final current = navigationShell.currentIndex;
    final bagCount = context.select<CartCubit, int>(
      (cart) => cart.state.count,
    );

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavBar(
        currentIndex: current,
        badges: {NavItem.bagIndex: bagCount},
        // Tapping the active tab goes back to its first screen.
        onTap: (index) =>
            navigationShell.goBranch(index, initialLocation: index == current),
      ),
    );
  }
}
