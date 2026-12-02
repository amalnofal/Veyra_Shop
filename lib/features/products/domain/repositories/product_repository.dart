import '../entities/category.dart';
import '../entities/product.dart';
import '../entities/product_page.dart';
import '../entities/product_sort.dart';

abstract class ProductRepository {
  Future<ProductPage> getProducts({
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  });

  Future<ProductPage> getProductsByCategory(
    String slug, {
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  });

  Future<ProductPage> searchProducts(
    String query, {
    required int skip,
    required int limit,
  });

  Future<Product> getProduct(int id);

  /// Resolves many ids at once, reusing already fetched products.
  /// Ids that no longer exist in the catalog are skipped.
  Future<List<Product>> getProductsByIds(List<int> ids);

  Future<List<ProductCategory>> getCategories();

  /// Category slug -> thumbnail of its first product, fetched in one request.
  Future<Map<String, String>> getCategoryThumbnails();
}
