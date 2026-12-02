import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

import '../utils/product_grid.dart';
import '../utils/responsive.dart';
import 'skeleton_card.dart';

class LoadingGrid extends StatelessWidget {
  const LoadingGrid({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFEDF0F4),
      highlightColor: const Color(0xFFF8F9FB),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(context.pagePadding),
        gridDelegate: productGridDelegate(context),
        itemCount: itemCount,
        itemBuilder: (_, _) => const SkeletonCard(),
      ),
    );
  }
}
