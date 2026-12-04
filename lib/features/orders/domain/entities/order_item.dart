import 'package:equatable/equatable.dart';

/// A product as it was when the order was placed (title, image and price are
/// a snapshot, so later catalog changes never rewrite order history).
class OrderItem extends Equatable {
  const OrderItem({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
  });

  final int productId;
  final String title;
  final String thumbnail;
  final double price;
  final int quantity;

  double get total => price * quantity;

  @override
  List<Object?> get props => [productId, title, thumbnail, price, quantity];
}
