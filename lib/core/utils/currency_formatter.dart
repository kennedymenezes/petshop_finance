import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final _formatter = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: 'R\$',
    decimalDigits: 2,
  );

  static final _compactFormatter = NumberFormat.compactCurrency(
    locale: 'pt_BR',
    symbol: 'R\$',
    decimalDigits: 1,
  );

  static String format(double value) {
    return _formatter.format(value);
  }

  static String formatCompact(double value) {
    return _compactFormatter.format(value);
  }

  static String formatSigned(double value) {
    final prefix = value >= 0 ? '+' : '';
    return '$prefix ${_formatter.format(value)}';
  }
}
