import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../../../core/widgets/safe_network_image.dart';
import '../../../domain/entities/product.dart';

class HomeHero extends StatelessWidget {
  const HomeHero({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final imageWidth = (context.screenWidth * 0.32).clamp(100.0, 200.0).toDouble();

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        color: AppColors.heroBackground,
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: imageWidth,
              child: ColoredBox(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: SafeNetworkImage(url: product.gallery.first),
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 200),
              child: Padding(
                padding: EdgeInsets.fromLTRB(18, 22, imageWidth + 14, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('THE EDIT', style: styles.overline),
                    const SizedBox(height: 8),
                    // Scales down instead of wrapping on narrow phones.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(text: 'Make room for\n'),
                            TextSpan(
                              text: 'better living.',
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ],
                        ),
                        style: styles.headline.copyWith(
                          fontSize: 24 * context.fontFactor,
                          height: 1.08,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 38),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        textStyle: styles.label,
                      ),
                      onPressed: () => context.push(
                        '/products?category=${product.category}',
                      ),
                      child: const Text('Explore the collection'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
