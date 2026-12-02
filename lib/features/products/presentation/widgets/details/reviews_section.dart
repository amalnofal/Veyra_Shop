import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/product.dart';
import 'review_card.dart';

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key, required this.reviews});

  final List<ProductReview> reviews;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Customer reviews', style: context.textStyles.title),
        const SizedBox(height: 14),
        for (final review in reviews) ReviewCard(review: review),
      ],
    );
  }
}
