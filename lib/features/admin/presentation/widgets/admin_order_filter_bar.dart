import 'package:material_ui/material_ui.dart';

import '../../../orders/domain/entities/order_status.dart';
import '../cubit/admin_orders_state.dart';
import 'status_choice_chip.dart';

/// "All" plus one chip per status, each with its number of orders.
class AdminOrderFilterBar extends StatelessWidget {
  const AdminOrderFilterBar({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final AdminOrdersState state;
  final ValueChanged<OrderStatus?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          StatusChoiceChip(
            label: 'All (${state.orders.length})',
            selected: state.filter == null,
            onSelected: () => onChanged(null),
          ),
          for (final status in OrderStatus.values) ...[
            const SizedBox(width: 8),
            StatusChoiceChip(
              label: '${status.label} (${state.countOf(status)})',
              selected: state.filter == status,
              onSelected: () => onChanged(status),
            ),
          ],
        ],
      ),
    );
  }
}
