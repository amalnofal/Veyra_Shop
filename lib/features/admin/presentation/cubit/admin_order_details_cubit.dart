import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_status.dart';
import '../../domain/entities/admin_order.dart';
import '../../domain/repositories/admin_repository.dart';
import 'admin_order_details_state.dart';

/// One order opened from the admin list. The list updates itself from
/// Firestore, so this only tracks the status the admin just saved.
class AdminOrderDetailsCubit extends Cubit<AdminOrderDetailsState> {
  AdminOrderDetailsCubit(this._repository, AdminOrder adminOrder)
    : _uid = adminOrder.uid,
      super(AdminOrderDetailsState(order: adminOrder.order));

  final AdminRepository _repository;
  final String _uid;

  /// Returns an error message, or null when the status was saved.
  Future<String?> setStatus(OrderStatus status) async {
    final order = state.order;
    if (state.updating || status == order.status) return null;

    emit(AdminOrderDetailsState(order: order, updating: true));
    try {
      await _repository
          .updateOrderStatus(uid: _uid, orderId: order.id, status: status)
          .timeout(const Duration(seconds: 15));
      _done(order.withStatus(status));
      return null;
    } on Failure catch (e) {
      _done(order);
      return e.message;
    } on TimeoutException {
      _done(order);
      return "We couldn't update the order. Check your connection and try again.";
    } catch (_) {
      _done(order);
      return 'Something went wrong. Please try again.';
    }
  }

  void _done(Order order) {
    if (!isClosed) emit(AdminOrderDetailsState(order: order));
  }
}
