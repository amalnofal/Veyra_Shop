import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/safe_network_image.dart';
import '../../../auth/presentation/widgets/auth_text_field.dart';
import '../utils/product_validators.dart';

/// One image link per line, with a small preview of the valid ones.
class ImageUrlsField extends StatelessWidget {
  const ImageUrlsField({
    super.key,
    required this.controller,
    this.enabled = true,
  });

  final TextEditingController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AuthTextField(
          controller: controller,
          enabled: enabled,
          label: 'Image links',
          hint: 'One link per line. The first is the main image.',
          validator: ProductValidators.imageUrls,
          keyboardType: TextInputType.multiline,
          minLines: 3,
          maxLines: 6,
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            final urls = ProductValidators.parseImageUrls(
              value.text,
            ).where(ProductValidators.isWebUrl).take(8).toList();
            if (urls.isEmpty) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(top: 10),
              child: SizedBox(
                height: 64,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: urls.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) => ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: 64,
                      height: 64,
                      child: ColoredBox(
                        color: AppColors.imageBackground,
                        child: SafeNetworkImage(
                          key: ValueKey(urls[index]),
                          url: urls[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
