import '../../domain/entities/order.dart';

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
}
