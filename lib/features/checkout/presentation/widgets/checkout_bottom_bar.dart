import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/widgets/auth_error_banner.dart';

/// The Place order button, pinned under the checkout, with any error above it.
class CheckoutBottomBar extends StatelessWidget {
  const CheckoutBottomBar({
    super.key,
    required this.total,
    required this.canPlace,
    required this.isPlacing,
    required this.error,
    required this.onPlace,
  });

  final double total;
  final bool canPlace;
  final bool isPlacing;
  final String? error;
  final VoidCallback onPlace;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;
    final error = this.error;

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Color(0x14172033),
            blurRadius: 14,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(padding, 14, padding, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (error != null) AuthErrorBanner(message: error),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: 'Place order · ${Formatters.money(total)}',
                  icon: Icons.check_rounded,
                  isLoading: isPlacing,
                  onPressed: canPlace ? onPlace : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
