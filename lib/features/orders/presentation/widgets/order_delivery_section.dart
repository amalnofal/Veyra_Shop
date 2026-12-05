import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../checkout/presentation/widgets/checkout_section.dart';

/// The delivery address saved with the order.
class OrderDeliverySection extends StatelessWidget {
  const OrderDeliverySection({super.key, required this.address});

  final Address address;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return CheckoutSection(
      title: 'Delivery address',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(address.fullName, style: styles.subtitle),
          const SizedBox(height: 4),
          Text(address.phone, style: styles.caption),
          const SizedBox(height: 6),
          Text(address.line, style: styles.body),
          if (address.notes.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(address.notes, style: styles.caption),
          ],
        ],
      ),
    );
  }
}
