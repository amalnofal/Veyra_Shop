import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';
import 'list_status.dart';

class SearchState extends Equatable {
  const SearchState({
    this.query = '',
    this.status = ListStatus.initial,
    this.results = const [],
    this.hasMore = false,
    this.isLoadingMore = false,
    this.total = 0,
    this.recent = const [],
  });

  final String query;
  final ListStatus status;
  final List<Product> results;
  final bool hasMore;
  final bool isLoadingMore;
  final int total;
  final List<String> recent;

  SearchState copyWith({
    String? query,
    ListStatus? status,
    List<Product>? results,
    bool? hasMore,
    bool? isLoadingMore,
    int? total,
    List<String>? recent,
  }) {
    return SearchState(
      query: query ?? this.query,
      status: status ?? this.status,
      results: results ?? this.results,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      total: total ?? this.total,
      recent: recent ?? this.recent,
    );
  }

  @override
  List<Object?> get props => [
    query,
    status,
    results,
    hasMore,
    isLoadingMore,
    total,
    recent,
  ];
}
