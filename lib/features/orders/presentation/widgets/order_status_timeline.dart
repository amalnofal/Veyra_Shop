import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/order_status.dart';
import 'order_timeline_step.dart';

/// Processing, Shipped and Delivered, filled up to the current [status].
class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    const steps = OrderStatus.values;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          OrderTimelineStep(label: steps[i].label, reached: i <= status.index),
          if (i < steps.length - 1)
            Expanded(
              child: Padding(
                // Centers the line on the dots (24px tall).
                padding: const EdgeInsets.only(top: 11, left: 4, right: 4),
                child: Container(
                  height: 2,
                  color: i < status.index ? AppColors.primary : AppColors.border,
                ),
              ),
            ),
        ],
      ],
    );
  }
}
