import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snack_bar.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/cubit/form_status.dart';
import '../../../auth/presentation/widgets/auth_text_field.dart';
import '../../../products/domain/entities/product.dart';
import '../cubit/admin_product_form_cubit.dart';
import '../cubit/admin_product_form_state.dart';
import '../utils/product_validators.dart';
import 'category_dropdown.dart';
import 'image_urls_field.dart';

/// Add or edit form. The price field holds the original price: the price the
/// customer pays is that minus the discount (see `Product.originalPrice`).
class AdminProductForm extends StatefulWidget {
  const AdminProductForm({super.key, this.product});

  /// The product being edited, or null to add a new one.
  final Product? product;

  @override
  State<AdminProductForm> createState() => _AdminProductFormState();
}

class _AdminProductFormState extends State<AdminProductForm> {
  final _formKey = GlobalKey<FormState>();
  // Errors appear after the first failed submit, not while typing.
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _price;
  late final TextEditingController _discount;
  late final TextEditingController _stock;
  late final TextEditingController _brand;
  late final TextEditingController _images;
  String? _category;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    _title = TextEditingController(text: product?.title ?? '');
    _description = TextEditingController(text: product?.description ?? '');
    _price = TextEditingController(
      text: product == null ? '' : product.originalPrice.toStringAsFixed(2),
    );
    _discount = TextEditingController(
      text: product == null || !product.hasDiscount
          ? ''
          : _plainNumber(product.discountPercentage),
    );
    _stock = TextEditingController(text: product?.stock.toString() ?? '');
    _brand = TextEditingController(text: product?.brand ?? '');
    _images = TextEditingController(text: product?.gallery.join('\n') ?? '');
    _category = product?.category;
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _price.dispose();
    _discount.dispose();
    _stock.dispose();
    _brand.dispose();
    _images.dispose();
    super.dispose();
  }

  static String _plainNumber(double value) =>
      value % 1 == 0 ? value.toStringAsFixed(0) : value.toString();

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }
    final category = _category;
    if (category == null) {
      AppSnackBar.show(context, 'Choose a category first');
      return;
    }

    final existing = widget.product;
    final images = ProductValidators.parseImageUrls(_images.text);
    final discount = ProductValidators.parseNumber(_discount.text) ?? 0.0;
    final brand = _brand.text.trim();

    context.read<AdminProductFormCubit>().save(
      Product(
        id: existing?.id ?? 0,
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: category,
        price: _priceAfterDiscount(
          ProductValidators.parseNumber(_price.text)!,
          discount,
        ),
        discountPercentage: discount,
        rating: existing?.rating ?? 0,
        stock: int.parse(_stock.text.trim()),
        thumbnail: images.first,
        brand: brand.isEmpty ? null : brand,
        images: images,
        tags: existing?.tags ?? const [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminProductFormCubit, AdminProductFormState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == FormStatus.success) {
          AppSnackBar.show(
            context,
            _isEditing ? 'Product updated' : 'Product added',
          );
          context.pop(true);
        } else if (state.status == FormStatus.failure && state.error != null) {
          AppSnackBar.show(context, state.error!);
        }
      },
      builder: (context, state) {
        final enabled = !state.isSubmitting;

        return Form(
          key: _formKey,
          autovalidateMode: _autovalidate,
          child: ListView(
            padding: EdgeInsets.all(context.pagePadding),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              AuthTextField(
                controller: _title,
                enabled: enabled,
                label: 'Title',
                hint: 'Product name',
                validator: ProductValidators.title,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: _description,
                enabled: enabled,
                label: 'Description',
                hint: 'What makes this product worth buying',
                validator: ProductValidators.description,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                minLines: 3,
                maxLines: 6,
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AuthTextField(
                      controller: _price,
                      enabled: enabled,
                      label: 'Price',
                      hint: '0.00',
                      validator: ProductValidators.price,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AuthTextField(
                      controller: _discount,
                      enabled: enabled,
                      label: 'Discount (%)',
                      hint: '0',
                      validator: ProductValidators.discount,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              _PayPreview(price: _price, discount: _discount),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AuthTextField(
                      controller: _stock,
                      enabled: enabled,
                      label: 'Stock',
                      hint: '0',
                      validator: ProductValidators.stock,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AuthTextField(
                      controller: _brand,
                      enabled: enabled,
                      label: 'Brand (optional)',
                      hint: 'Brand name',
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CategoryDropdown(
                categories: state.categories,
                status: state.categoriesStatus,
                selected: _category,
                enabled: enabled,
                onChanged: (value) => setState(() => _category = value),
                onRetry: context.read<AdminProductFormCubit>().loadCategories,
              ),
              const SizedBox(height: 16),
              ImageUrlsField(controller: _images, enabled: enabled),
              const SizedBox(height: 24),
              PrimaryButton(
                label: _isEditing ? 'Save changes' : 'Add product',
                icon: Icons.check_rounded,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// What the customer pays: the price minus the discount, to the cent.
double _priceAfterDiscount(double price, double discount) {
  return (price * (1 - discount / 100) * 100).roundToDouble() / 100;
}

/// Shows the price after the discount while the admin types.
class _PayPreview extends StatelessWidget {
  const _PayPreview({required this.price, required this.discount});

  final TextEditingController price;
  final TextEditingController discount;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([price, discount]),
      builder: (context, _) {
        final amount = ProductValidators.parseNumber(price.text);
        final percent = ProductValidators.parseNumber(discount.text) ?? 0.0;
        final valid =
            ProductValidators.price(price.text) == null &&
            ProductValidators.discount(discount.text) == null;
        if (!valid || amount == null) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            'Customers pay ${Formatters.money(_priceAfterDiscount(amount, percent))}',
            style: context.textStyles.caption,
          ),
        );
      },
    );
  }
}
