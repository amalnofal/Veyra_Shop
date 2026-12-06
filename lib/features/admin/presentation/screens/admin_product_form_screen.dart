import 'package:material_ui/material_ui.dart';

import '../../../products/domain/entities/product.dart';
import '../widgets/admin_product_form.dart';

class AdminProductFormScreen extends StatelessWidget {
  const AdminProductFormScreen({super.key, this.product});

  /// The product being edited, or null to add a new one.
  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product == null ? 'Add product' : 'Edit product'),
      ),
      body: SafeArea(child: AdminProductForm(product: product)),
    );
  }
}
