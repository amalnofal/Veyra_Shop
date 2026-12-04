import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../orders/domain/entities/payment_method.dart';
import 'checkout_section.dart';
import 'payment_option_tile.dart';

class CheckoutPaymentSection extends StatelessWidget {
  const CheckoutPaymentSection({
    super.key,
    required this.selected,
    required this.enabled,
    required this.onSelected,
  });

  final PaymentMethod selected;
  final bool enabled;
  final ValueChanged<PaymentMethod> onSelected;

  @override
  Widget build(BuildContext context) {
    return CheckoutSection(
      title: 'Payment method',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final method in PaymentMethod.values) ...[
            PaymentOptionTile(
              method: method,
              selected: method == selected,
              onTap: enabled ? () => onSelected(method) : null,
            ),
            const SizedBox(height: 8),
          ],
          Text(
            'Demo checkout: no real payment is processed.',
            style: context.textStyles.small,
          ),
        ],
      ),
    );
  }
}
