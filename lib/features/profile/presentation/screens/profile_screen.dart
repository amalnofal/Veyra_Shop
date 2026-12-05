import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/box_icon.dart';
import '../../../admin/presentation/cubit/admin_cubit.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../widgets/edit_name_sheet.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu.dart';
import '../widgets/profile_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select<AuthCubit, AppUser?>(
      (auth) => auth.state.user,
    );
    final isAdmin = context.select<AdminCubit, bool>((admin) => admin.state);
    final padding = context.pagePadding;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(padding, 20, padding, 24),
          children: [
            ProfileHeader(
              user: user,
              onEditName: () => showEditNameSheet(context, user?.name ?? ''),
            ),
            const SizedBox(height: 28),
            ProfileMenu(
              children: [
                ProfileTile(
                  icon: const BoxIcon(),
                  label: 'My orders',
                  onTap: () => context.push(AppRoutes.orders),
                ),
                ProfileTile(
                  icon: const Icon(Icons.location_on_outlined),
                  label: 'My addresses',
                  onTap: () => context.push(AppRoutes.addresses),
                ),
                ProfileTile(
                  icon: const Icon(Icons.lock_outline_rounded),
                  label: 'Change password',
                  onTap: () => context.push(AppRoutes.changePassword),
                ),
                if (isAdmin)
                  ProfileTile(
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    label: 'Admin panel',
                    onTap: () => context.push(AppRoutes.admin),
                  ),
                ProfileTile(
                  icon: const Icon(Icons.logout_rounded),
                  label: 'Sign out',
                  isDestructive: true,
                  onTap: context.read<AuthCubit>().signOut,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
