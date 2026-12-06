import 'package:equatable/equatable.dart';

import '../../../orders/domain/entities/order.dart';

class AdminOrderDetailsState extends Equatable {
  const AdminOrderDetailsState({required this.order, this.updating = false});

  final Order order;

  /// True while a new status is being saved.
  final bool updating;

  @override
  List<Object?> get props => [order, updating];
}
