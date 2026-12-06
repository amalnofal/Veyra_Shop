import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snack_bar.dart';
import '../../../checkout/presentation/widgets/checkout_section.dart';
import '../../../orders/domain/entities/order_status.dart';
import '../cubit/admin_order_details_cubit.dart';
import '../cubit/admin_order_details_state.dart';
import 'status_choice_chip.dart';

/// Chooses the new status of the open order. A change is saved at once and
/// the customer's Orders screen follows live.
class OrderStatusPicker extends StatelessWidget {
  const OrderStatusPicker({super.key});

  Future<void> _change(BuildContext context, OrderStatus status) async {
    final error = await context.read<AdminOrderDetailsCubit>().setStatus(
      status,
    );
    if (context.mounted) {
      AppSnackBar.show(context, error ?? 'Status set to ${status.label}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminOrderDetailsCubit, AdminOrderDetailsState>(
      builder: (context, state) {
        return CheckoutSection(
          title: 'Update status',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'The customer sees the new status right away.',
                style: context.textStyles.caption,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final status in OrderStatus.values)
                    StatusChoiceChip(
                      label: status.label,
                      selected: state.order.status == status,
                      onSelected: state.updating
                          ? null
                          : () => _change(context, status),
                    ),
                ],
              ),
              if (state.updating) ...[
                const SizedBox(height: 12),
                const LinearProgressIndicator(color: AppColors.primary),
              ],
            ],
          ),
        );
      },
    );
  }
}
