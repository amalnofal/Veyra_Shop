/// Sort options mapped to DummyJSON `sortBy` / `order` query parameters.
enum ProductSort {
  featured('Featured', null, null),
  priceLow('Price: low to high', 'price', 'asc'),
  priceHigh('Price: high to low', 'price', 'desc'),
  topRated('Top rated', 'rating', 'desc'),
  bestDeals('Best deals', 'discountPercentage', 'desc');

  const ProductSort(this.label, this.sortBy, this.order);

  final String label;
  final String? sortBy;
  final String? order;
}
