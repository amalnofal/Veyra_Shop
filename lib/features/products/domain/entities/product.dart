import 'package:equatable/equatable.dart';

class ProductReview extends Equatable {
  const ProductReview({
    required this.rating,
    required this.comment,
    required this.reviewerName,
    required this.date,
  });

  final int rating;
  final String comment;
  final String reviewerName;
  final DateTime? date;

  @override
  List<Object?> get props => [rating, comment, reviewerName, date];
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.thumbnail,
    this.brand,
    this.images = const [],
    this.tags = const [],
    this.reviews = const [],
    this.availabilityStatus,
    this.warrantyInformation,
    this.shippingInformation,
    this.returnPolicy,
    this.minimumOrderQuantity,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String thumbnail;
  final String? brand;
  final List<String> images;
  final List<String> tags;
  final List<ProductReview> reviews;
  final String? availabilityStatus;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? returnPolicy;
  final int? minimumOrderQuantity;

  /// DummyJSON ids stay below this; products added by an admin start here.
  static const customIdStart = 1000;

  /// Created by an admin (stored in Firestore) rather than served by DummyJSON.
  bool get isCustom => id >= customIdStart;

  bool get inStock => stock > 0;

  bool get hasDiscount => discountPercentage > 0;

  /// DummyJSON returns the discounted price; derive the original from it.
  double get originalPrice =>
      hasDiscount ? price / (1 - discountPercentage / 100) : price;

  List<String> get gallery => images.isNotEmpty ? images : [thumbnail];

  @override
  List<Object?> get props => [id, title, price, stock, thumbnail];
}
