import 'package:equatable/equatable.dart';

import '../../../cart/domain/entities/cart_line.dart';
import '../../../cart/domain/entities/cart_summary.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/payment_method.dart';

enum CheckoutStatus { editing, placing, success, failure }

class CheckoutState extends Equatable {
  const CheckoutState({
    required this.lines,
    this.addressId,
    this.payment = PaymentMethod.cashOnDelivery,
    this.status = CheckoutStatus.editing,
    this.error,
    this.order,
  });

  /// The bag as it was when the user tapped Checkout.
  final List<CartLine> lines;

  /// The address chosen by the user; null means "use the default one".
  final String? addressId;
  final PaymentMethod payment;
  final CheckoutStatus status;

  /// Only meaningful while [status] is `failure`.
  final String? error;

  /// The placed order, once [status] is `success`.
  final Order? order;

  CartSummary get summary => CartSummary.fromLines(lines);

  bool get isPlacing => status == CheckoutStatus.placing;

  CheckoutState copyWith({
    String? addressId,
    PaymentMethod? payment,
    CheckoutStatus? status,
    String? error,
    Order? order,
  }) {
    return CheckoutState(
      lines: lines,
      addressId: addressId ?? this.addressId,
      payment: payment ?? this.payment,
      status: status ?? this.status,
      error: error ?? this.error,
      order: order ?? this.order,
    );
  }

  @override
  List<Object?> get props => [
    lines,
    addressId,
    payment,
    status,
    error,
    order,
  ];
}
