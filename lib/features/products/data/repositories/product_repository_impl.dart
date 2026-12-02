import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_page.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

/// Wraps the remote data source with a small in-memory cache so the same
/// product is never fetched twice (cart, favorites and details all share it).
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._remote);

  final ProductRemoteDataSource _remote;

  final Map<int, Product> _productCache = {};
  final Map<int, Future<Product?>> _inFlight = {};
  List<ProductCategory>? _categories;
  Map<String, String>? _categoryThumbnails;

  ProductPage _remember(ProductPage page) {
    for (final p in page.products) {
      _productCache[p.id] = p;
    }
    return page;
  }

  @override
  Future<ProductPage> getProducts({
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  }) async =>
      _remember(await _remote.getProducts(skip: skip, limit: limit, sort: sort));

  @override
  Future<ProductPage> getProductsByCategory(
    String slug, {
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  }) async =>
      _remember(await _remote.getProductsByCategory(slug,
          skip: skip, limit: limit, sort: sort));

  @override
  Future<ProductPage> searchProducts(
    String query, {
    required int skip,
    required int limit,
  }) async =>
      _remember(
          await _remote.searchProducts(query, skip: skip, limit: limit));

  @override
  Future<Product> getProduct(int id) async {
    final product = await _resolve(id);
    if (product == null) {
      throw Exception('Product $id not found');
    }
    return product;
  }

  @override
  Future<List<Product>> getProductsByIds(List<int> ids) async {
    final results = await Future.wait(ids.map(_resolve));
    return results.whereType<Product>().toList();
  }

  Future<Product?> _resolve(int id) {
    final cached = _productCache[id];
    if (cached != null) return Future.value(cached);

    // Share one request between concurrent callers asking for the same id.
    return _inFlight.putIfAbsent(id, () async {
      try {
        final product = await _remote.getProduct(id);
        if (product != null) _productCache[id] = product;
        return product;
      } finally {
        _inFlight.remove(id);
      }
    });
  }

  @override
  Future<List<ProductCategory>> getCategories() async =>
      _categories ??= await _remote.getCategories();

  @override
  Future<Map<String, String>> getCategoryThumbnails() async =>
      _categoryThumbnails ??= await _remote.getCategoryThumbnails();
}
