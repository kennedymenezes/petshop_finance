import 'package:flutter/material.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/models/monthly_summary_model.dart';
import '../../../data/repositories/transaction_repository.dart';
import '../../../shared/enums/transaction_type.dart';

class DashboardProvider extends ChangeNotifier {
  final TransactionRepository _repository = TransactionRepository();

  double _balance = 0;
  double _totalIncome = 0;
  double _totalExpense = 0;
  double _incomeChange = 0;
  double _expenseChange = 0;
  List<MonthlySummaryModel> _monthlySummaries = [];
  List<TransactionModel> _recentTransactions = [];
  bool _isLoading = false;

  double get balance => _balance;
  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get incomeChange => _incomeChange;
  double get expenseChange => _expenseChange;
  List<MonthlySummaryModel> get monthlySummaries => _monthlySummaries;
  List<TransactionModel> get recentTransactions => _recentTransactions;
  bool get isLoading => _isLoading;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    final startOfLastMonth = DateTime(now.year, now.month - 1, 1);
    final endOfLastMonth = DateTime(now.year, now.month, 0, 23, 59, 59);

    // Current month totals
    _totalIncome = await _repository.getTotalByType(
      TransactionType.income,
      startDate: startOfMonth,
      endDate: endOfMonth,
    );
    _totalExpense = await _repository.getTotalByType(
      TransactionType.expense,
      startDate: startOfMonth,
      endDate: endOfMonth,
    );

    // Previous month totals for % change
    final lastMonthIncome = await _repository.getTotalByType(
      TransactionType.income,
      startDate: startOfLastMonth,
      endDate: endOfLastMonth,
    );
    final lastMonthExpense = await _repository.getTotalByType(
      TransactionType.expense,
      startDate: startOfLastMonth,
      endDate: endOfLastMonth,
    );

    _incomeChange = lastMonthIncome > 0
        ? ((_totalIncome - lastMonthIncome) / lastMonthIncome) * 100
        : 0;
    _expenseChange = lastMonthExpense > 0
        ? ((_totalExpense - lastMonthExpense) / lastMonthExpense) * 100
        : 0;

    // Overall balance
    final allIncome = await _repository.getTotalByType(TransactionType.income);
    final allExpense = await _repository.getTotalByType(TransactionType.expense);
    _balance = allIncome - allExpense;

    // Monthly summaries (last 6 months)
    _monthlySummaries = await _repository.getMonthlySummaries(6);

    // Recent transactions
    _recentTransactions = await _repository.getAll(limit: 5);

    _isLoading = false;
    notifyListeners();
  }
}
