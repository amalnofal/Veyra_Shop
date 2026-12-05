import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select<AuthCubit, AppUser?>(
      (auth) => auth.state.user,
    );
    final padding = context.pagePadding;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(padding, 20, padding, 24),
          children: [
            ProfileHeader(user: user),
            const SizedBox(height: 28),
            ProfileTile(
              icon: Icons.receipt_long_outlined,
              label: 'My orders',
              onTap: () => context.push(AppRoutes.orders),
            ),
            const SizedBox(height: 10),
            ProfileTile(
              icon: Icons.location_on_outlined,
              label: 'My addresses',
              onTap: () => context.push(AppRoutes.addresses),
            ),
            const SizedBox(height: 10),
            ProfileTile(
              icon: Icons.logout_rounded,
              label: 'Sign out',
              isDestructive: true,
              onTap: context.read<AuthCubit>().signOut,
            ),
          ],
        ),
      ),
    );
  }
}
