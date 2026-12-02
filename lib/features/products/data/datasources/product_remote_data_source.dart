import 'package:dio/dio.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_page.dart';
import '../../domain/entities/product_sort.dart';
import '../models/product_model.dart';

/// Talks to DummyJSON. This is the only class that knows about the API shape.
class ProductRemoteDataSource {
  ProductRemoteDataSource(this._dio);

  final Dio _dio;

  Future<ProductPage> getProducts({
    required int skip,
    required int limit,
    required ProductSort sort,
  }) =>
      _page('/products', skip: skip, limit: limit, sort: sort);

  Future<ProductPage> getProductsByCategory(
    String slug, {
    required int skip,
    required int limit,
    required ProductSort sort,
  }) =>
      _page('/products/category/$slug', skip: skip, limit: limit, sort: sort);

  Future<ProductPage> searchProducts(
    String query, {
    required int skip,
    required int limit,
  }) =>
      _page(
        '/products/search',
        skip: skip,
        limit: limit,
        sort: ProductSort.featured,
        extra: {'q': query},
      );

  Future<Product?> getProduct(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/products/$id');
      return ProductModel.fromJson(response.data!);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw _toFailure(e);
    }
  }

  Future<List<ProductCategory>> getCategories() async {
    try {
      final response = await _dio.get<List<dynamic>>('/products/categories');
      return response.data!
          .map((c) => ProductModel.categoryFromJson(c as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _toFailure(e);
    }
  }

  Future<Map<String, String>> getCategoryThumbnails() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/products',
        queryParameters: {'limit': 0, 'select': 'category,thumbnail'},
      );
      final result = <String, String>{};
      for (final item in response.data!['products'] as List) {
        final map = item as Map<String, dynamic>;
        final category = map['category'] as String?;
        final thumbnail = map['thumbnail'] as String?;
        if (category != null && thumbnail != null) {
          result.putIfAbsent(category, () => thumbnail);
        }
      }
      return result;
    } on DioException catch (e) {
      throw _toFailure(e);
    }
  }

  Future<ProductPage> _page(
    String path, {
    required int skip,
    required int limit,
    required ProductSort sort,
    Map<String, dynamic> extra = const {},
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: {
          'limit': limit,
          'skip': skip,
          if (sort.sortBy != null) 'sortBy': sort.sortBy,
          if (sort.order != null) 'order': sort.order,
          ...extra,
        },
      );
      return ProductModel.pageFromJson(response.data!);
    } on DioException catch (e) {
      throw _toFailure(e);
    }
  }

  Failure _toFailure(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const Failure(
            'Could not reach the server. Check your connection and try again.');
      default:
        return const Failure(
            "We couldn't load the collection. Please try again.");
    }
  }
}
