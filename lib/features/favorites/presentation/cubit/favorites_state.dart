import 'package:equatable/equatable.dart';

import '../../../products/presentation/cubit/list_status.dart';

class FavoritesState extends Equatable {
  const FavoritesState({this.ids = const [], this.status = ListStatus.loading});

  /// Favorite product ids, newest first.
  final List<int> ids;
  final ListStatus status;

  bool contains(int productId) => ids.contains(productId);

  @override
  List<Object?> get props => [ids, status];
}
