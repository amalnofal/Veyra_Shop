/// Validation and parsing for the admin product form.
abstract final class ProductValidators {
  static String? title(String? value) {
    if ((value ?? '').trim().length < 3) return 'Enter a product title';
    return null;
  }

  static String? description(String? value) {
    if ((value ?? '').trim().length < 10) {
      return 'Describe the product in at least 10 characters';
    }
    return null;
  }

  static String? price(String? value) {
    final number = parseNumber(value);
    if (number == null || number <= 0 || number > 1000000) {
      return 'Enter a price above 0';
    }
    return null;
  }

  /// Optional: empty means no discount.
  static String? discount(String? value) {
    if ((value ?? '').trim().isEmpty) return null;
    final number = parseNumber(value);
    if (number == null || number < 0 || number >= 100) {
      return 'Enter a value from 0 to 99';
    }
    return null;
  }

  static String? stock(String? value) {
    final number = int.tryParse((value ?? '').trim());
    if (number == null || number < 0) return 'Enter a whole number, 0 or more';
    return null;
  }

  static String? imageUrls(String? value) {
    final urls = parseImageUrls(value);
    if (urls.isEmpty) return 'Add at least one image link';
    if (!urls.every(isWebUrl)) {
      return 'Each line must be a full link starting with http:// or https://';
    }
    return null;
  }

  /// Accepts `12.5` and `12,5`.
  static double? parseNumber(String? value) {
    return double.tryParse((value ?? '').trim().replaceAll(',', '.'));
  }

  /// One link per line; the first one becomes the thumbnail.
  static List<String> parseImageUrls(String? value) {
    return [
      for (final line in (value ?? '').split('\n'))
        if (line.trim().isNotEmpty) line.trim(),
    ];
  }

  static bool isWebUrl(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.contains('.');
  }
}
