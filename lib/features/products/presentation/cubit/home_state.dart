import 'package:equatable/equatable.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import 'list_status.dart';

class HomeState extends Equatable {
  const HomeState({
    this.status = ListStatus.initial,
    this.categories = const [],
    this.thumbnails = const {},
    this.featured = const [],
    this.deals = const [],
    this.hero,
    this.error,
  });

  final ListStatus status;
  final List<ProductCategory> categories;
  final Map<String, String> thumbnails;
  final List<Product> featured;
  final List<Product> deals;

  /// Product shown in the hero banner.
  final Product? hero;
  final String? error;

  @override
  List<Object?> get props => [
    status,
    categories,
    thumbnails,
    featured,
    deals,
    hero,
    error,
  ];
}
