import 'package:intl/intl.dart';

class Formatters {
  static String currency(num value) {
    return NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 2,
    ).format(value);
  }

  static String number(num value) {
    return NumberFormat("#,##0").format(value);
  }

  static String rating(double value) {
    return value.toStringAsFixed(1);
  }

  static String percentage(num value) {
    return "${value.toStringAsFixed(0)}%";
  }
}