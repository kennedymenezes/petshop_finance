import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../database/database_constants.dart';
import '../models/transaction_model.dart';
import '../models/monthly_summary_model.dart';
import '../../shared/enums/transaction_type.dart';
import '../../shared/enums/transaction_category.dart';

class TransactionRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<Database> get _db => _dbHelper.database;

  Future<void> insert(TransactionModel transaction) async {
    final db = await _db;
    await db.insert(
      DatabaseConstants.tableTransactions,
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> update(TransactionModel transaction) async {
    final db = await _db;
    await db.update(
      DatabaseConstants.tableTransactions,
      transaction.toMap(),
      where: '${DatabaseConstants.colId} = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete(
      DatabaseConstants.tableTransactions,
      where: '${DatabaseConstants.colId} = ?',
      whereArgs: [id],
    );
  }

  Future<List<TransactionModel>> getAll({
    TransactionType? type,
    String? search,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) async {
    final db = await _db;
    final where = <String>[];
    final whereArgs = <dynamic>[];

    if (type != null) {
      where.add('${DatabaseConstants.colType} = ?');
      whereArgs.add(type.dbValue);
    }

    if (search != null && search.isNotEmpty) {
      where.add('${DatabaseConstants.colDescription} LIKE ?');
      whereArgs.add('%$search%');
    }

    if (startDate != null) {
      where.add('${DatabaseConstants.colDate} >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      where.add('${DatabaseConstants.colDate} <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final results = await db.query(
      DatabaseConstants.tableTransactions,
      where: where.isEmpty ? null : where.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: '${DatabaseConstants.colDate} DESC',
      limit: limit,
    );

    return results.map((map) => TransactionModel.fromMap(map)).toList();
  }

  Future<double> getTotalByType(TransactionType type, {DateTime? startDate, DateTime? endDate}) async {
    final db = await _db;
    final where = <String>['${DatabaseConstants.colType} = ?'];
    final whereArgs = <dynamic>[type.dbValue];

    if (startDate != null) {
      where.add('${DatabaseConstants.colDate} >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      where.add('${DatabaseConstants.colDate} <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final result = await db.rawQuery(
      'SELECT COALESCE(SUM(${DatabaseConstants.colAmount}), 0) as total '
      'FROM ${DatabaseConstants.tableTransactions} '
      'WHERE ${where.join(' AND ')}',
      whereArgs,
    );

    return (result.first['total'] as num).toDouble();
  }

  Future<List<MonthlySummaryModel>> getMonthlySummaries(int count) async {
    final db = await _db;
    final now = DateTime.now();
    final summaries = <MonthlySummaryModel>[];

    for (var i = count - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i, 1);
      final endDate = DateTime(date.year, date.month + 1, 0, 23, 59, 59);

      final incomeResult = await db.rawQuery(
        'SELECT COALESCE(SUM(${DatabaseConstants.colAmount}), 0) as total '
        'FROM ${DatabaseConstants.tableTransactions} '
        'WHERE ${DatabaseConstants.colType} = ? '
        'AND ${DatabaseConstants.colDate} >= ? '
        'AND ${DatabaseConstants.colDate} <= ?',
        ['income', date.toIso8601String(), endDate.toIso8601String()],
      );

      final expenseResult = await db.rawQuery(
        'SELECT COALESCE(SUM(${DatabaseConstants.colAmount}), 0) as total '
        'FROM ${DatabaseConstants.tableTransactions} '
        'WHERE ${DatabaseConstants.colType} = ? '
        'AND ${DatabaseConstants.colDate} >= ? '
        'AND ${DatabaseConstants.colDate} <= ?',
        ['expense', date.toIso8601String(), endDate.toIso8601String()],
      );

      summaries.add(MonthlySummaryModel(
        year: date.year,
        month: date.month,
        totalIncome: (incomeResult.first['total'] as num).toDouble(),
        totalExpense: (expenseResult.first['total'] as num).toDouble(),
      ));
    }

    return summaries;
  }

  Future<Map<TransactionCategory, double>> getExpensesByCategory({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await _db;
    final where = <String>['${DatabaseConstants.colType} = ?'];
    final whereArgs = <dynamic>['expense'];

    if (startDate != null) {
      where.add('${DatabaseConstants.colDate} >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      where.add('${DatabaseConstants.colDate} <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final result = await db.rawQuery(
      'SELECT ${DatabaseConstants.colCategory}, SUM(${DatabaseConstants.colAmount}) as total '
      'FROM ${DatabaseConstants.tableTransactions} '
      'WHERE ${where.join(' AND ')} '
      'GROUP BY ${DatabaseConstants.colCategory} '
      'ORDER BY total DESC',
      whereArgs,
    );

    final map = <TransactionCategory, double>{};
    for (final row in result) {
      final category = TransactionCategory.fromDb(row['category'] as String);
      map[category] = (row['total'] as num).toDouble();
    }
    return map;
  }

  Future<double> getAverageTicket({DateTime? startDate, DateTime? endDate}) async {
    final db = await _db;
    final where = <String>['${DatabaseConstants.colType} = ?'];
    final whereArgs = <dynamic>['income'];

    if (startDate != null) {
      where.add('${DatabaseConstants.colDate} >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      where.add('${DatabaseConstants.colDate} <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final result = await db.rawQuery(
      'SELECT COALESCE(AVG(${DatabaseConstants.colAmount}), 0) as avg_ticket '
      'FROM ${DatabaseConstants.tableTransactions} '
      'WHERE ${where.join(' AND ')}',
      whereArgs,
    );

    return (result.first['avg_ticket'] as num).toDouble();
  }

  Future<String> getHighestRevenueWeekday({DateTime? startDate, DateTime? endDate}) async {
    final transactions = await getAll(
      type: TransactionType.income,
      startDate: startDate,
      endDate: endDate,
    );

    if (transactions.isEmpty) return '-';

    final weekdayTotals = <int, double>{};
    for (final t in transactions) {
      weekdayTotals[t.date.weekday] = (weekdayTotals[t.date.weekday] ?? 0) + t.amount;
    }

    final bestDay = weekdayTotals.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    ).key;

    const weekdays = {
      1: 'Segunda', 2: 'Terca', 3: 'Quarta',
      4: 'Quinta', 5: 'Sexta', 6: 'Sabado', 7: 'Domingo',
    };

    return weekdays[bestDay] ?? '-';
  }

  Future<MapEntry<TransactionCategory, double>?> getHighestExpenseCategory({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final categories = await getExpensesByCategory(
      startDate: startDate,
      endDate: endDate,
    );

    if (categories.isEmpty) return null;

    return categories.entries.reduce((a, b) => a.value > b.value ? a : b);
  }

  Future<List<double>> getBalanceEvolution(int months) async {
    final now = DateTime.now();
    final balances = <double>[];
    var runningBalance = 0.0;

    for (var i = months - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i, 1);
      final endDate = DateTime(date.year, date.month + 1, 0, 23, 59, 59);

      final income = await getTotalByType(
        TransactionType.income,
        startDate: date,
        endDate: endDate,
      );
      final expense = await getTotalByType(
        TransactionType.expense,
        startDate: date,
        endDate: endDate,
      );

      runningBalance += income - expense;
      balances.add(runningBalance);
    }

    return balances;
  }
}
