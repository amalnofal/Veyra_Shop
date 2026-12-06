import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_page.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/custom_product_remote_data_source.dart';
import '../datasources/product_remote_data_source.dart';

/// Merges DummyJSON with the admin products from Firestore, and keeps a small
/// in-memory cache so the same product is never fetched twice (cart,
/// favorites and details all share it).
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._remote, this._custom);

  final ProductRemoteDataSource _remote;
  final CustomProductRemoteDataSource _custom;

  /// How long the admin products are reused before a first page reloads them.
  static const _customTtl = Duration(seconds: 30);

  final Map<int, Product> _productCache = {};
  final Map<int, Future<Product?>> _inFlight = {};
  List<ProductCategory>? _categories;
  Map<String, String>? _categoryThumbnails;

  List<Product>? _customProducts;
  DateTime? _customLoadedAt;
  Future<List<Product>>? _customLoad;

  // ---- admin products ----------------------------------------------------

  /// Admin products for a list request. Later pages reuse what the first page
  /// loaded, so the offsets stay consistent while scrolling.
  Future<List<Product>> _customFor(int skip) {
    final cached = _customProducts;
    final loadedAt = _customLoadedAt;
    if (cached != null && skip > 0) return Future.value(cached);

    final fresh =
        loadedAt != null && DateTime.now().difference(loadedAt) < _customTtl;
    if (cached != null && fresh) return Future.value(cached);

    // Concurrent callers (Home asks several times) share one request.
    return _customLoad ??= _fetchCustom().whenComplete(
      () => _customLoad = null,
    );
  }

  /// A failure (offline, rules not published yet) means "no admin products",
  /// so the DummyJSON catalog keeps working.
  Future<List<Product>> _fetchCustom() async {
    try {
      _storeCustom(await _custom.getAll());
      return _customProducts!;
    } catch (_) {
      return _customProducts ?? const [];
    }
  }

  void _storeCustom(List<Product> products) {
    _customProducts = products;
    _customLoadedAt = DateTime.now();
    for (final p in products) {
      _productCache[p.id] = p;
    }
  }

  /// The loaded list stays as the fallback if the reload fails (offline).
  @override
  void invalidateCustomProducts() => _customLoadedAt = null;

  void _forgetCustom(int id) {
    _customProducts = null;
    _customLoadedAt = null;
    _productCache.remove(id);
  }

  List<Product> _sorted(List<Product> products, ProductSort sort) {
    // Firestore already returns them newest first, which is "featured".
    switch (sort) {
      case ProductSort.featured:
        return products;
      case ProductSort.priceLow:
        return [...products]..sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceHigh:
        return [...products]..sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.topRated:
        return [...products]..sort((a, b) => b.rating.compareTo(a.rating));
      case ProductSort.bestDeals:
        return [...products]..sort(
          (a, b) => b.discountPercentage.compareTo(a.discountPercentage),
        );
    }
  }

  bool _matches(Product product, String query) {
    final q = query.toLowerCase();
    return product.title.toLowerCase().contains(q) ||
        product.description.toLowerCase().contains(q) ||
        product.category.toLowerCase().contains(q) ||
        (product.brand ?? '').toLowerCase().contains(q) ||
        product.tags.any((t) => t.toLowerCase().contains(q));
  }

  /// One page of `custom` followed by DummyJSON, as a single list. [remote]
  /// loads a DummyJSON page for the given skip and limit.
  Future<ProductPage> _merged(
    List<Product> custom, {
    required int skip,
    required int limit,
    required Future<ProductPage> Function(int skip, int limit) remote,
  }) async {
    final head = custom.skip(skip).take(limit).toList();
    final remoteLimit = limit - head.length;
    final remoteSkip = skip > custom.length ? skip - custom.length : 0;

    // Even a page made only of admin products asks DummyJSON for one item,
    // because the response carries the total.
    final page = await remote(remoteSkip, remoteLimit > 0 ? remoteLimit : 1);
    final tail = remoteLimit > 0 ? page.products : const <Product>[];

    return _remember(
      ProductPage(
        products: [...head, ...tail],
        total: page.total + custom.length,
        skip: skip,
      ),
    );
  }

  ProductPage _remember(ProductPage page) {
    for (final p in page.products) {
      _productCache[p.id] = p;
    }
    return page;
  }

  // ---- catalog -------------------------------------------------------------

  @override
  Future<ProductPage> getProducts({
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  }) async {
    final custom = _sorted(await _customFor(skip), sort);
    return _merged(
      custom,
      skip: skip,
      limit: limit,
      remote: (s, l) => _remote.getProducts(skip: s, limit: l, sort: sort),
    );
  }

  @override
  Future<ProductPage> getProductsByCategory(
    String slug, {
    required int skip,
    required int limit,
    ProductSort sort = ProductSort.featured,
  }) async {
    final all = await _customFor(skip);
    final custom = _sorted(all.where((p) => p.category == slug).toList(), sort);
    return _merged(
      custom,
      skip: skip,
      limit: limit,
      remote: (s, l) =>
          _remote.getProductsByCategory(slug, skip: s, limit: l, sort: sort),
    );
  }

  @override
  Future<ProductPage> searchProducts(
    String query, {
    required int skip,
    required int limit,
  }) async {
    final all = await _customFor(skip);
    final custom = all.where((p) => _matches(p, query)).toList();
    return _merged(
      custom,
      skip: skip,
      limit: limit,
      remote: (s, l) => _remote.searchProducts(query, skip: s, limit: l),
    );
  }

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
        final Product? product;
        if (id >= Product.customIdStart) {
          final custom = await _customFor(0);
          product = custom.where((p) => p.id == id).firstOrNull;
        } else {
          product = await _remote.getProduct(id);
        }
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

  // ---- admin ---------------------------------------------------------------

  @override
  Future<List<Product>> getCustomProducts() async {
    final products = await _custom.getAll();
    _storeCustom(products);
    return products;
  }

  @override
  Future<void> saveCustomProduct(Product product) async {
    await _custom.save(product);
    _forgetCustom(product.id);
  }

  @override
  Future<void> deleteCustomProduct(int id) async {
    await _custom.delete(id);
    _forgetCustom(id);
  }
}
