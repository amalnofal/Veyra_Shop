/// Demo order statuses. New orders start as [processing].
enum OrderStatus {
  processing('Processing'),
  shipped('Shipped'),
  delivered('Delivered');

  const OrderStatus(this.label);

  final String label;
}
