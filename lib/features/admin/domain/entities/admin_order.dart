import 'package:equatable/equatable.dart';

import '../../../orders/domain/entities/order.dart';

/// An order together with the uid of the customer who placed it, which the
/// admin needs to find `users/{uid}/orders/{id}` when changing its status.
class AdminOrder extends Equatable {
  const AdminOrder({required this.uid, required this.order});

  final String uid;
  final Order order;

  @override
  List<Object?> get props => [uid, order];
}
