import 'package:equatable/equatable.dart';

import '../../../addresses/domain/entities/address.dart';
import 'order_item.dart';
import 'order_status.dart';
import 'payment_method.dart';

class Order extends Equatable {
  const Order({
    required this.id,
    required this.orderNumber,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.status = OrderStatus.processing,
    this.createdAt,
  });

  /// Short, readable number derived from the Firestore id.
  static String numberFor(String id) => 'VEY-${id.substring(0, 6).toUpperCase()}';

  final String id;
  final String orderNumber;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingFee;
  final PaymentMethod paymentMethod;

  /// The address as it was at checkout time.
  final Address deliveryAddress;
  final OrderStatus status;

  /// Null until the server stamps it.
  final DateTime? createdAt;

  double get total => subtotal + shippingFee;

  Order withStatus(OrderStatus status) {
    return Order(
      id: id,
      orderNumber: orderNumber,
      items: items,
      subtotal: subtotal,
      shippingFee: shippingFee,
      paymentMethod: paymentMethod,
      deliveryAddress: deliveryAddress,
      status: status,
      createdAt: createdAt,
    );
  }

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    items,
    subtotal,
    shippingFee,
    paymentMethod,
    deliveryAddress,
    status,
    createdAt,
  ];
}
