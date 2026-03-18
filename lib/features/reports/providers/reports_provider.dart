import 'package:flutter/material.dart';
import '../../../data/repositories/transaction_repository.dart';
import '../../../shared/enums/report_period.dart';
import '../../../shared/enums/transaction_type.dart';
import '../../../shared/enums/transaction_category.dart';

class ReportsProvider extends ChangeNotifier {
  final TransactionRepository _repository = TransactionRepository();

  ReportPeriod _period = ReportPeriod.monthly;
  Map<TransactionCategory, double> _expensesByCategory = {};
  List<double> _balanceEvolution = [];
  double _averageTicket = 0;
  String _highestRevenueWeekday = '-';
  MapEntry<TransactionCategory, double>? _highestExpenseCategory;
  double _vsLastPeriod = 0;
  double _totalIncome = 0;
  double _totalExpense = 0;
  bool _isLoading = false;

  ReportPeriod get period => _period;
  Map<TransactionCategory, double> get expensesByCategory => _expensesByCategory;
  List<double> get balanceEvolution => _balanceEvolution;
  double get averageTicket => _averageTicket;
  String get highestRevenueWeekday => _highestRevenueWeekday;
  MapEntry<TransactionCategory, double>? get highestExpenseCategory => _highestExpenseCategory;
  double get vsLastPeriod => _vsLastPeriod;
  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  bool get isLoading => _isLoading;

  double get totalExpenses => _expensesByCategory.values.fold(0.0, (a, b) => a + b);

  void setPeriod(ReportPeriod period) {
    _period = period;
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    final now = DateTime.now();
    final months = _period.months;
    final startDate = DateTime(now.year, now.month - months + 1, 1);
    final endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    // Previous period for comparison
    final prevStart = DateTime(now.year, now.month - (months * 2) + 1, 1);
    final prevEnd = DateTime(now.year, now.month - months + 1, 0, 23, 59, 59);

    _totalIncome = await _repository.getTotalByType(
      TransactionType.income,
      startDate: startDate,
      endDate: endDate,
    );
    _totalExpense = await _repository.getTotalByType(
      TransactionType.expense,
      startDate: startDate,
      endDate: endDate,
    );

    final prevIncome = await _repository.getTotalByType(
      TransactionType.income,
      startDate: prevStart,
      endDate: prevEnd,
    );

    _vsLastPeriod = prevIncome > 0
        ? ((_totalIncome - prevIncome) / prevIncome) * 100
        : 0;

    _expensesByCategory = await _repository.getExpensesByCategory(
      startDate: startDate,
      endDate: endDate,
    );

    _balanceEvolution = await _repository.getBalanceEvolution(months);

    _averageTicket = await _repository.getAverageTicket(
      startDate: startDate,
      endDate: endDate,
    );

    _highestRevenueWeekday = await _repository.getHighestRevenueWeekday(
      startDate: startDate,
      endDate: endDate,
    );

    _highestExpenseCategory = await _repository.getHighestExpenseCategory(
      startDate: startDate,
      endDate: endDate,
    );

    _isLoading = false;
    notifyListeners();
  }
}
