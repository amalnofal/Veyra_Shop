import 'package:equatable/equatable.dart';

import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/order.dart';

class OrdersState extends Equatable {
  const OrdersState({this.orders = const [], this.status = ListStatus.loading});

  /// Order history, newest first.
  final List<Order> orders;
  final ListStatus status;

  @override
  List<Object?> get props => [orders, status];
}
