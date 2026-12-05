import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/domain/entities/app_user.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user, required this.onEditName});

  final AppUser? user;
  final VoidCallback onEditName;

  String get _displayName {
    final name = user?.name?.trim();
    return name == null || name.isEmpty ? 'Welcome' : name;
  }

  String get _initial {
    final source = (user?.name?.trim().isNotEmpty ?? false)
        ? user!.name!.trim()
        : (user?.email ?? 'V');
    return source.isEmpty ? 'V' : source[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      children: [
        Text('YOUR ACCOUNT', style: styles.overline),
        const SizedBox(height: 16),
        Container(
          width: 76,
          height: 76,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryTint, width: 2),
          ),
          child: Text(
            _initial,
            style: styles.headline.copyWith(color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                _displayName,
                textAlign: TextAlign.center,
                style: styles.title,
              ),
            ),
            if (user != null)
              IconButton(
                onPressed: onEditName,
                tooltip: 'Edit name',
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
          ],
        ),
        if (user != null) ...[
          const SizedBox(height: 2),
          Text(user!.email, textAlign: TextAlign.center, style: styles.caption),
        ],
      ],
    );
  }
}
