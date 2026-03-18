class MonthlySummaryModel {
  final int year;
  final int month;
  final double totalIncome;
  final double totalExpense;

  MonthlySummaryModel({
    required this.year,
    required this.month,
    required this.totalIncome,
    required this.totalExpense,
  });

  double get balance => totalIncome - totalExpense;

  String get monthLabel {
    const months = [
      'Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
      'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez',
    ];
    return months[month - 1];
  }
}
