import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/safe_network_image.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.number,
    required this.name,
    required this.imageUrl,
    required this.highlighted,
    required this.onTap,
  });

  final int number;
  final String name;
  final String? imageUrl;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Material(
      color: highlighted ? AppColors.primarySoft : Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(13),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: categoryImageRatio,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: imageUrl == null
                    ? const Icon(
                        Icons.inventory_2_outlined,
                        size: 32,
                        color: AppColors.primary,
                      )
                    : SafeNetworkImage(url: imageUrl),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      number.toString().padLeft(2, '0'),
                      style: styles.small,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: styles.subtitle.copyWith(height: 1.3),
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

  static const categoryImageRatio = 1.1;
}
