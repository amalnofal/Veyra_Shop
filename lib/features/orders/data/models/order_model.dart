import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;

import '../../../addresses/domain/entities/address.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import '../../domain/entities/order_status.dart';
import '../../domain/entities/payment_method.dart';

abstract final class OrderModel {
  /// The Firestore fields of an order. `createdAt` is added by the data source.
  static Map<String, dynamic> toMap(Order order) => {
    'orderNumber': order.orderNumber,
    'items': [
      for (final item in order.items)
        {
          'productId': item.productId,
          'title': item.title,
          'thumbnail': item.thumbnail,
          'price': item.price,
          'quantity': item.quantity,
        },
    ],
    'subtotal': order.subtotal,
    'shippingFee': order.shippingFee,
    'total': order.total,
    'paymentMethod': order.paymentMethod.name,
    'deliveryAddress': {
      'fullName': order.deliveryAddress.fullName,
      'phone': order.deliveryAddress.phone,
      'street': order.deliveryAddress.street,
      'city': order.deliveryAddress.city,
      'notes': order.deliveryAddress.notes,
    },
    'status': order.status.name,
  };

  /// Returns null for documents that are not a usable order.
  static Order? fromDoc(String id, Map<String, dynamic> data) {
    final rawItems = data['items'];
    final rawAddress = data['deliveryAddress'];
    if (rawItems is! List || rawAddress is! Map<String, dynamic>) return null;

    final items = [
      for (final raw in rawItems)
        if (raw is Map<String, dynamic>)
          OrderItem(
            productId: (raw['productId'] as num?)?.toInt() ?? 0,
            title: raw['title'] as String? ?? '',
            thumbnail: raw['thumbnail'] as String? ?? '',
            price: (raw['price'] as num?)?.toDouble() ?? 0,
            quantity: (raw['quantity'] as num?)?.toInt() ?? 1,
          ),
    ];
    if (items.isEmpty) return null;

    return Order(
      id: id,
      orderNumber: data['orderNumber'] as String? ?? Order.numberFor(id),
      items: items,
      subtotal: (data['subtotal'] as num?)?.toDouble() ?? 0,
      shippingFee: (data['shippingFee'] as num?)?.toDouble() ?? 0,
      paymentMethod: _byName(
        PaymentMethod.values,
        data['paymentMethod'],
        PaymentMethod.cashOnDelivery,
      ),
      deliveryAddress: Address(
        fullName: rawAddress['fullName'] as String? ?? '',
        phone: rawAddress['phone'] as String? ?? '',
        street: rawAddress['street'] as String? ?? '',
        city: rawAddress['city'] as String? ?? '',
        notes: rawAddress['notes'] as String? ?? '',
      ),
      status: _byName(OrderStatus.values, data['status'], OrderStatus.processing),
      // Null while the server timestamp of a just placed order is pending.
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  static T _byName<T extends Enum>(List<T> values, Object? name, T fallback) {
    return name is String ? values.asNameMap()[name] ?? fallback : fallback;
  }
}
