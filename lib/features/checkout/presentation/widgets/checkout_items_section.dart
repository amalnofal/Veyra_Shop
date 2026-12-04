import 'package:material_ui/material_ui.dart';

import '../../../cart/domain/entities/cart_line.dart';
import 'checkout_item_row.dart';
import 'checkout_section.dart';

class CheckoutItemsSection extends StatelessWidget {
  const CheckoutItemsSection({super.key, required this.lines});

  final List<CartLine> lines;

  @override
  Widget build(BuildContext context) {
    final count = lines.fold(0, (sum, line) => sum + line.quantity);

    return CheckoutSection(
      title: count == 1 ? '1 item' : '$count items',
      child: Column(
        children: [
          for (var i = 0; i < lines.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(height: 1),
              ),
            CheckoutItemRow(line: lines[i]),
          ],
        ],
      ),
    );
  }
}
