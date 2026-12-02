import '../../../../core/utils/formatters.dart';
import '../../domain/entities/product.dart';

extension ProductUi on Product {
  /// Brand when available, otherwise the readable category name.
  String get eyebrowLabel {
    final name = brand;
    if (name != null && name.isNotEmpty) return name;
    return Formatters.slugToTitle(category);
  }
}
