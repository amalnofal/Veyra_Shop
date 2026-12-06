import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../orders/domain/entities/order_status.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/admin_order.dart';
import '../../domain/repositories/admin_repository.dart';
import 'admin_orders_state.dart';

/// Live list of every customer's orders for the admin Orders screen.
class AdminOrdersCubit extends Cubit<AdminOrdersState> {
  AdminOrdersCubit(this._repository) : super(const AdminOrdersState()) {
    _listen();
  }

  final AdminRepository _repository;
  StreamSubscription<List<AdminOrder>>? _subscription;

  void retry() => _listen();

  void setFilter(OrderStatus? filter) {
    emit(
      AdminOrdersState(
        orders: state.orders,
        status: state.status,
        filter: filter,
      ),
    );
  }

  void _listen() {
    _subscription?.cancel();
    emit(AdminOrdersState(filter: state.filter));

    _subscription = _repository.watchAllOrders().listen(
      (orders) => emit(
        AdminOrdersState(
          orders: orders,
          status: ListStatus.success,
          filter: state.filter,
        ),
      ),
      onError: (_) => emit(
        AdminOrdersState(status: ListStatus.failure, filter: state.filter),
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
