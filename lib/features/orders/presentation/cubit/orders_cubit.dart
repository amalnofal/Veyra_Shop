import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import 'orders_state.dart';

/// Live order history for the My orders screen. Created with the screen:
/// orders are only needed there, and the uid cannot change while it is open.
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._repository, this._uid) : super(const OrdersState()) {
    _listen();
  }

  final OrderRepository _repository;
  final String? _uid;
  StreamSubscription<List<Order>>? _subscription;

  void retry() => _listen();

  void _listen() {
    _subscription?.cancel();
    emit(const OrdersState());

    final uid = _uid;
    if (uid == null) {
      emit(const OrdersState(status: ListStatus.failure));
      return;
    }
    _subscription = _repository
        .watchOrders(uid)
        .listen(
          (orders) =>
              emit(OrdersState(orders: orders, status: ListStatus.success)),
          onError: (_) => emit(const OrdersState(status: ListStatus.failure)),
        );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
