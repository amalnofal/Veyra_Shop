import '../entities/category.dart';
import '../entities/product.dart';
import '../entities/product_page.dart';
import '../entities/product_sort.dart';

/// The catalog is DummyJSON plus the products an admin added in Firestore.
/// Admin products are listed first, then DummyJSON, each in the chosen sort.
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

  /// Makes the next first-page request reload the admin products instead of
  /// reusing the ones loaded a moment ago (pull to refresh).
  void invalidateCustomProducts();

  Future<List<ProductCategory>> getCategories();

  /// Category slug -> thumbnail of its first product, fetched in one request.
  Future<Map<String, String>> getCategoryThumbnails();

  /// Admin only: the products stored in Firestore, newest first. Throws a
  /// `Failure` when they cannot be loaded.
  Future<List<Product>> getCustomProducts();

  /// Admin only: creates the product when its id is 0, otherwise updates it.
  Future<void> saveCustomProduct(Product product);

  /// Admin only.
  Future<void> deleteCustomProduct(int id);
}
