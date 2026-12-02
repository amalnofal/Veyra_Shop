import 'package:intl/intl.dart';

abstract final class Formatters {
  static final _money = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final _date = DateFormat('MMM d, yyyy');

  static String money(num value) => _money.format(value);

  static String date(DateTime value) => _date.format(value);

  /// 'smart-watches' -> 'Smart Watches'
  static String slugToTitle(String slug) => slug
      .split('-')
      .where((w) => w.isNotEmpty)
      .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
}
