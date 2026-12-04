import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_snack_bar.dart';
import '../../../../core/utils/responsive.dart';
import '../cubit/cart_products_state.dart';
import 'cart_line_tile.dart';
import 'cart_summary_bar.dart';

/// The bag with items: scrolling list on top, totals pinned at the bottom.
class CartContent extends StatelessWidget {
  const CartContent({super.key, required this.state});

  final CartProductsState state;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(padding, 4, padding, 16),
            itemCount: state.lines.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, index) {
              final line = state.lines[index];
              return CartLineTile(key: ValueKey(line.product.id), line: line);
            },
          ),
        ),
        CartSummaryBar(
          summary: state.summary,
          // Checkout is built in a later step.
          onCheckout: () =>
              AppSnackBar.show(context, 'Checkout is coming in the next step'),
        ),
      ],
    );
  }
}
