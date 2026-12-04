import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/address.dart';
import '../cubit/addresses_cubit.dart';

/// One saved address with its set default, edit and delete actions.
class AddressCard extends StatelessWidget {
  const AddressCard({
    super.key,
    required this.address,
    required this.isDefault,
    required this.onTap,
  });

  final Address address;
  final bool isDefault;
  final VoidCallback onTap;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete this address?'),
        content: const Text('It will be removed from your account.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      context.read<AddressesCubit>().remove(address.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final addresses = context.read<AddressesCubit>();
    const compact = VisualDensity.compact;

    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isDefault ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(address.fullName, style: styles.subtitle),
                  ),
                  if (isDefault) const _DefaultChip(),
                ],
              ),
              const SizedBox(height: 6),
              Text(address.phone, style: styles.caption),
              const SizedBox(height: 8),
              Text(address.line, style: styles.body),
              if (address.notes.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  address.notes,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: styles.caption,
                ),
              ],
              const SizedBox(height: 4),
              const Divider(height: 1),
              Align(
                alignment: Alignment.centerRight,
                child: Wrap(
                  children: [
                    if (!isDefault)
                      TextButton(
                        style: TextButton.styleFrom(visualDensity: compact),
                        onPressed: () => addresses.setDefault(address.id),
                        child: const Text('Set as default'),
                      ),
                    TextButton(
                      style: TextButton.styleFrom(visualDensity: compact),
                      onPressed: () =>
                          context.push(AppRoutes.addressForm, extra: address),
                      child: const Text('Edit'),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: compact,
                        foregroundColor: AppColors.danger,
                      ),
                      onPressed: () => _confirmDelete(context),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DefaultChip extends StatelessWidget {
  const _DefaultChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'Default',
        style: context.textStyles.labelStrong.copyWith(
          color: AppColors.primary,
          fontSize: 11,
        ),
      ),
    );
  }
}
