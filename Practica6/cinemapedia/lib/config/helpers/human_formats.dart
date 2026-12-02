import 'package:intl/intl.dart';


class HumanFormats {
  static String number(double number, {String locale = 'en'}) {
    return NumberFormat.compactCurrency(
      decimalDigits: 0,
      symbol: '',
      locale: locale,
    ).format(number);
  }

  static String decimal(double number, {String locale = 'en'}) =>
      NumberFormat('0.0', locale).format(number);
}