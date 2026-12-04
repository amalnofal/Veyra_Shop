import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../addresses/presentation/cubit/addresses_cubit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../cart/domain/entities/cart_line.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_item.dart';
import '../../../orders/domain/entities/payment_method.dart';
import '../../../orders/domain/repositories/order_repository.dart';
import 'checkout_state.dart';

/// State of one checkout: chosen address and payment, and placing the order.
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(
    this._orders,
    this._addresses,
    this._auth, {
    required List<CartLine> lines,
  }) : super(CheckoutState(lines: lines));

  final OrderRepository _orders;
  final AddressesCubit _addresses;
  final AuthCubit _auth;

  /// Created once and reused by every retry, so a retry after a timeout can
  /// only overwrite the same order, never create a second one.
  String? _orderId;

  // Changing a choice also clears a previous error message.
  void selectAddress(String addressId) => emit(
    state.copyWith(addressId: addressId, status: CheckoutStatus.editing),
  );

  void selectPayment(PaymentMethod payment) => emit(
    state.copyWith(payment: payment, status: CheckoutStatus.editing),
  );

  Future<void> placeOrder() async {
    if (state.isPlacing || state.status == CheckoutStatus.success) return;

    final uid = _auth.state.user?.uid;
    final address = _addresses.state.resolve(state.addressId);
    if (uid == null || state.lines.isEmpty) return;
    if (address == null) {
      _fail('Please add a delivery address to place your order.');
      return;
    }
    for (final line in state.lines) {
      if (line.quantity > line.product.stock) {
        _fail(
          '${line.product.title} is no longer available in this quantity. '
          'Please update your bag.',
        );
        return;
      }
    }

    emit(state.copyWith(status: CheckoutStatus.placing));

    final id = _orderId ??= _orders.newId(uid);
    final summary = state.summary;
    final order = Order(
      id: id,
      orderNumber: Order.numberFor(id),
      items: [
        for (final line in state.lines)
          OrderItem(
            productId: line.product.id,
            title: line.product.title,
            thumbnail: line.product.thumbnail,
            price: line.product.price,
            quantity: line.quantity,
          ),
      ],
      subtotal: summary.subtotal,
      shippingFee: summary.shipping,
      paymentMethod: state.payment,
      deliveryAddress: address,
    );

    try {
      // Offline, a Firestore write never completes, so give up waiting.
      await _orders.place(uid, order).timeout(const Duration(seconds: 20));
      if (isClosed) return;
      emit(state.copyWith(status: CheckoutStatus.success, order: order));
    } on TimeoutException {
      _fail(
        "We couldn't confirm your order. Check your connection and try again. "
        "Trying again won't create a duplicate order.",
      );
    } catch (_) {
      _fail("We couldn't place your order. Please try again.");
    }
  }

  void _fail(String message) {
    if (isClosed) return;
    emit(state.copyWith(status: CheckoutStatus.failure, error: message));
  }
}
