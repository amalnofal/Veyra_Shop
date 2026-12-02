import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../domain/entities/product.dart';
import 'promise_row.dart';

class PromisesBox extends StatelessWidget {
  const PromisesBox({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final warranty = product.warrantyInformation;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: const BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          PromiseRow(
            icon: Icons.local_shipping_outlined,
            title: 'Delivery',
            text: product.shippingInformation ?? 'Ships in 3–5 days',
          ),
          PromiseRow(
            icon: Icons.assignment_return_outlined,
            title: 'Returns',
            text: product.returnPolicy ?? '30-day returns',
          ),
          if (warranty != null)
            PromiseRow(
              icon: Icons.verified_user_outlined,
              title: 'Warranty',
              text: warranty,
            ),
        ],
      ),
    );
  }
}
