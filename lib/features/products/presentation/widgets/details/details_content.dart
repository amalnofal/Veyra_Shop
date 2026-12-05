import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/responsive.dart';
import '../../cubit/product_details_cubit.dart';
import '../../cubit/product_details_state.dart';
import '../../utils/product_ui.dart';
import 'availability_row.dart';
import 'price_row.dart';
import 'product_gallery.dart';
import 'promises_box.dart';
import 'purchase_row.dart';
import 'rating_row.dart';
import 'reviews_section.dart';
import 'tag_chips.dart';

class DetailsContent extends StatelessWidget {
  const DetailsContent({super.key, required this.state});

  final ProductDetailsState state;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final product = state.product!;
    final discount = product.discountPercentage.round();
    final padding = context.pagePadding;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(padding, 8, padding, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductGallery(
            images: product.gallery,
            selectedIndex: state.imageIndex,
            onChanged: context.read<ProductDetailsCubit>().selectImage,
            badge: discount > 0 ? '$discount% OFF' : null,
          ),
          const SizedBox(height: 22),
          Text(product.eyebrowLabel.toUpperCase(), style: styles.overline),
          const SizedBox(height: 8),
          Text(product.title, style: styles.display),
          // Admin products have no rating yet.
          if (product.rating > 0) ...[
            const SizedBox(height: 10),
            RatingRow(product: product),
          ],
          const SizedBox(height: 14),
          PriceRow(product: product),
          const SizedBox(height: 16),
          Text(product.description, style: styles.bodyMuted),
          const Divider(height: 32),
          AvailabilityRow(product: product),
          const SizedBox(height: 14),
          PurchaseRow(state: state),
          const SizedBox(height: 22),
          PromisesBox(product: product),
          if (product.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            TagChips(tags: product.tags),
          ],
          if (product.reviews.isNotEmpty) ...[
            const SizedBox(height: 36),
            ReviewsSection(reviews: product.reviews),
          ],
        ],
      ),
    );
  }
}
