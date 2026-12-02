import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/safe_network_image.dart';

class GalleryThumbnails extends StatelessWidget {
  const GalleryThumbnails({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final selected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onTap(index),
            child: Container(
              width: 62,
              height: 62,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.border,
                  width: selected ? 2 : 1,
                ),
              ),
              child: SafeNetworkImage(url: images[index]),
            ),
          );
        },
      ),
    );
  }
}
