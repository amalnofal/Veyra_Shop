import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_page.dart';

abstract final class ProductModel {
  static Product fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: (json['title'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      category: (json['category'] ?? '') as String,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      thumbnail: (json['thumbnail'] ?? '') as String,
      brand: json['brand'] as String?,
      images: List<String>.from(json['images'] as List? ?? const []),
      tags: List<String>.from(json['tags'] as List? ?? const []),
      reviews: (json['reviews'] as List? ?? const [])
          .map((r) => _reviewFromJson(r as Map<String, dynamic>))
          .toList(),
      availabilityStatus: json['availabilityStatus'] as String?,
      warrantyInformation: json['warrantyInformation'] as String?,
      shippingInformation: json['shippingInformation'] as String?,
      returnPolicy: json['returnPolicy'] as String?,
      minimumOrderQuantity: (json['minimumOrderQuantity'] as num?)?.toInt(),
    );
  }

  /// The fields an admin edits, as stored in `products/{id}`.
  static Map<String, dynamic> toMap(Product product) {
    return {
      'title': product.title,
      'description': product.description,
      'category': product.category,
      'price': product.price,
      'discountPercentage': product.discountPercentage,
      'rating': product.rating,
      'stock': product.stock,
      'thumbnail': product.thumbnail,
      'brand': product.brand,
      'images': product.images,
      'tags': product.tags,
    };
  }

  static ProductReview _reviewFromJson(Map<String, dynamic> json) {
    return ProductReview(
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      comment: (json['comment'] ?? '') as String,
      reviewerName: (json['reviewerName'] ?? 'Anonymous') as String,
      date: DateTime.tryParse((json['date'] ?? '') as String),
    );
  }

  static ProductPage pageFromJson(Map<String, dynamic> json) {
    return ProductPage(
      products: (json['products'] as List)
          .map((p) => fromJson(p as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      skip: (json['skip'] as num).toInt(),
    );
  }

  static ProductCategory categoryFromJson(Map<String, dynamic> json) {
    return ProductCategory(
      slug: json['slug'] as String,
      name: json['name'] as String,
    );
  }
}
