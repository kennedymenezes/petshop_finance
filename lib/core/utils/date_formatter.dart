import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static final _fullDate = DateFormat("d 'de' MMMM 'de' yyyy", 'pt_BR');
  static final _shortDate = DateFormat('dd/MM/yyyy', 'pt_BR');
  static final _monthYear = DateFormat('MMMM yyyy', 'pt_BR');
  static final _shortMonth = DateFormat('MMM', 'pt_BR');
  static final _dayMonth = DateFormat('dd MMM', 'pt_BR');
  static final _weekday = DateFormat('EEEE', 'pt_BR');

  static String full(DateTime date) => _fullDate.format(date);
  static String short(DateTime date) => _shortDate.format(date);
  static String monthYear(DateTime date) => _monthYear.format(date);
  static String shortMonth(DateTime date) => _shortMonth.format(date);
  static String dayMonth(DateTime date) => _dayMonth.format(date);
  static String weekday(DateTime date) => _weekday.format(date);

  static String relative(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    final diff = today.difference(dateOnly).inDays;

    if (diff == 0) return 'Hoje';
    if (diff == 1) return 'Ontem';
    if (diff < 7) return '$diff dias atras';
    return short(date);
  }

  static String groupLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    final diff = today.difference(dateOnly).inDays;

    if (diff == 0) return 'Hoje';
    if (diff == 1) return 'Ontem';
    return _fullDate.format(date);
  }
}
