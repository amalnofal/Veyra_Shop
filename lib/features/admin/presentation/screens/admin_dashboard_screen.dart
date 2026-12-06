import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/box_icon.dart';
import '../../../profile/presentation/widgets/profile_menu.dart';
import '../../../profile/presentation/widgets/profile_tile.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin panel')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            ProfileMenu(
              children: [
                ProfileTile(
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: 'Manage products',
                  onTap: () => context.push(AppRoutes.adminProducts),
                ),
                ProfileTile(
                  icon: const BoxIcon(),
                  label: 'Manage orders',
                  onTap: () => context.push(AppRoutes.adminOrders),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
