import 'package:equatable/equatable.dart';

import '../../../orders/domain/entities/order_status.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/admin_order.dart';

class AdminOrdersState extends Equatable {
  const AdminOrdersState({
    this.orders = const [],
    this.status = ListStatus.loading,
    this.filter,
  });

  /// Every order, newest first.
  final List<AdminOrder> orders;
  final ListStatus status;

  /// Null shows all statuses.
  final OrderStatus? filter;

  List<AdminOrder> get visible => filter == null
      ? orders
      : [
          for (final item in orders)
            if (item.order.status == filter) item,
        ];

  int countOf(OrderStatus status) =>
      orders.where((item) => item.order.status == status).length;

  @override
  List<Object?> get props => [orders, status, filter];
}
