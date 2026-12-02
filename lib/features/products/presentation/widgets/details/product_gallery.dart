import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/discount_badge.dart';
import '../../../../../core/widgets/safe_network_image.dart';
import 'gallery_thumbnails.dart';

/// Swipeable main image with a thumbnail strip below it.
class ProductGallery extends StatefulWidget {
  const ProductGallery({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.onChanged,
    this.badge,
  });

  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final String? badge;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  late final _controller = PageController(initialPage: widget.selectedIndex);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final badge = widget.badge;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: _controller,
                  itemCount: widget.images.length,
                  onPageChanged: widget.onChanged,
                  itemBuilder: (_, index) => Padding(
                    padding: const EdgeInsets.all(16),
                    child: SafeNetworkImage(url: widget.images[index]),
                  ),
                ),
                if (badge != null)
                  Positioned(top: 13, left: 13, child: DiscountBadge(label: badge)),
              ],
            ),
          ),
        ),
        if (widget.images.length > 1) ...[
          const SizedBox(height: 10),
          GalleryThumbnails(
            images: widget.images,
            selectedIndex: widget.selectedIndex,
            onTap: _goTo,
          ),
        ],
      ],
    );
  }
}
