import 'package:flutter/material.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/repositories/transaction_repository.dart';
import '../../../shared/enums/filter_type.dart';
import '../../../shared/enums/transaction_type.dart';

class HistoryProvider extends ChangeNotifier {
  final TransactionRepository _repository = TransactionRepository();

  List<TransactionModel> _transactions = [];
  FilterType _filter = FilterType.all;
  String _search = '';
  bool _isLoading = false;

  List<TransactionModel> get transactions => _transactions;
  FilterType get filter => _filter;
  String get search => _search;
  bool get isLoading => _isLoading;

  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalBalance => totalIncome - totalExpense;

  Map<String, List<TransactionModel>> get groupedTransactions {
    final map = <String, List<TransactionModel>>{};
    for (final t in _transactions) {
      final key = '${t.date.year}-${t.date.month.toString().padLeft(2, '0')}-${t.date.day.toString().padLeft(2, '0')}';
      map.putIfAbsent(key, () => []).add(t);
    }
    return map;
  }

  void setFilter(FilterType filter) {
    _filter = filter;
    loadData();
  }

  void setSearch(String search) {
    _search = search;
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    TransactionType? type;
    DateTime? startDate;
    DateTime? endDate;

    switch (_filter) {
      case FilterType.all:
        break;
      case FilterType.income:
        type = TransactionType.income;
        break;
      case FilterType.expense:
        type = TransactionType.expense;
        break;
      case FilterType.thisMonth:
        final now = DateTime.now();
        startDate = DateTime(now.year, now.month, 1);
        endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
        break;
    }

    _transactions = await _repository.getAll(
      type: type,
      search: _search.isNotEmpty ? _search : null,
      startDate: startDate,
      endDate: endDate,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteTransaction(String id) async {
    await _repository.delete(id);
    await loadData();
  }
}
