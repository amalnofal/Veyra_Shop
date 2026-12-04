/// Demo payment options. No real payment is ever processed.
enum PaymentMethod {
  cashOnDelivery('Cash on delivery', 'Pay when your order arrives'),
  card('Credit card', 'Demo only, no card is charged');

  const PaymentMethod(this.label, this.description);

  final String label;
  final String description;
}
