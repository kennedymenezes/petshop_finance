import '../../shared/enums/transaction_type.dart';
import '../../shared/enums/payment_method.dart';
import '../../shared/enums/transaction_category.dart';

class TransactionModel {
  final String id;
  final TransactionType type;
  final double amount;
  final String description;
  final TransactionCategory category;
  final DateTime date;
  final PaymentMethod paymentMethod;
  final String? notes;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.category,
    required this.date,
    required this.paymentMethod,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.dbValue,
      'amount': amount,
      'description': description,
      'category': category.dbValue,
      'date': date.toIso8601String(),
      'payment_method': paymentMethod.dbValue,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      type: TransactionType.fromDb(map['type'] as String),
      amount: (map['amount'] as num).toDouble(),
      description: map['description'] as String,
      category: TransactionCategory.fromDb(map['category'] as String),
      date: DateTime.parse(map['date'] as String),
      paymentMethod: PaymentMethod.fromDb(map['payment_method'] as String),
      notes: map['notes'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  TransactionModel copyWith({
    String? id,
    TransactionType? type,
    double? amount,
    String? description,
    TransactionCategory? category,
    DateTime? date,
    PaymentMethod? paymentMethod,
    String? notes,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      createdAt: createdAt,
    );
  }
}
