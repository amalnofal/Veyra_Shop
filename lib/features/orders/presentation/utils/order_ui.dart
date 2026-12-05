import '../../../../core/utils/formatters.dart';
import '../../domain/entities/order.dart';

/// The order date, or "Just now" while the server timestamp is still pending.
String orderDateLabel(Order order) {
  final createdAt = order.createdAt;
  return createdAt == null ? 'Just now' : Formatters.date(createdAt);
}
