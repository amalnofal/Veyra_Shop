import 'package:equatable/equatable.dart';

import '../../domain/entities/category.dart';
import 'list_status.dart';

class CategoriesState extends Equatable {
  const CategoriesState({
    this.status = ListStatus.initial,
    this.categories = const [],
    this.thumbnails = const {},
    this.error,
  });

  final ListStatus status;
  final List<ProductCategory> categories;
  final Map<String, String> thumbnails;
  final String? error;

  @override
  List<Object?> get props => [status, categories, thumbnails, error];
}
