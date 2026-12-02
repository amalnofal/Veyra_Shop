import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/product_sort.dart';
import 'list_status.dart';

class ProductListState extends Equatable {
  const ProductListState({
    this.status = ListStatus.initial,
    this.products = const [],
    this.hasMore = false,
    this.isLoadingMore = false,
    this.error,
    this.sort = ProductSort.featured,
    this.minPrice,
    this.maxPrice,
    this.categorySlug,
    this.total = 0,
  });

  final ListStatus status;
  final List<Product> products;
  final bool hasMore;
  final bool isLoadingMore;
  final String? error;
  final ProductSort sort;
  final double? minPrice;
  final double? maxPrice;
  final String? categorySlug;
  final int total;

  bool get hasPriceFilter => minPrice != null || maxPrice != null;

  bool get hasActiveFilters => hasPriceFilter || sort != ProductSort.featured;

  /// DummyJSON has no price filter, so it is applied on the client.
  List<Product> get visibleProducts => products.where((p) {
    if (minPrice != null && p.price < minPrice!) return false;
    if (maxPrice != null && p.price > maxPrice!) return false;
    return true;
  }).toList();

  ProductListState copyWith({
    ListStatus? status,
    List<Product>? products,
    bool? hasMore,
    bool? isLoadingMore,
    String? error,
    ProductSort? sort,
    double? minPrice,
    double? maxPrice,
    bool clearPriceFilter = false,
    String? categorySlug,
    bool clearCategory = false,
    int? total,
  }) {
    return ProductListState(
      status: status ?? this.status,
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      sort: sort ?? this.sort,
      minPrice: clearPriceFilter ? null : (minPrice ?? this.minPrice),
      maxPrice: clearPriceFilter ? null : (maxPrice ?? this.maxPrice),
      categorySlug: clearCategory ? null : (categorySlug ?? this.categorySlug),
      total: total ?? this.total,
    );
  }

  @override
  List<Object?> get props => [
    status,
    products,
    hasMore,
    isLoadingMore,
    error,
    sort,
    minPrice,
    maxPrice,
    categorySlug,
    total,
  ];
}
