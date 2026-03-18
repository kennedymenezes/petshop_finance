import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/repositories/transaction_repository.dart';
import '../../../shared/enums/transaction_type.dart';
import '../../../shared/enums/payment_method.dart';
import '../../../shared/enums/transaction_category.dart';

class TransactionFormProvider extends ChangeNotifier {
  final TransactionRepository _repository = TransactionRepository();
  final _uuid = const Uuid();

  TransactionType _type = TransactionType.income;
  double _amount = 0;
  String _description = '';
  TransactionCategory _category = TransactionCategory.services;
  DateTime _date = DateTime.now();
  PaymentMethod _paymentMethod = PaymentMethod.pix;
  String _notes = '';
  bool _isSaving = false;

  TransactionType get type => _type;
  double get amount => _amount;
  String get description => _description;
  TransactionCategory get category => _category;
  DateTime get date => _date;
  PaymentMethod get paymentMethod => _paymentMethod;
  String get notes => _notes;
  bool get isSaving => _isSaving;

  void setType(TransactionType type) {
    _type = type;
    // Reset category when switching type
    _category = type == TransactionType.income
        ? TransactionCategory.services
        : TransactionCategory.supplies;
    notifyListeners();
  }

  void setAmount(double amount) {
    _amount = amount;
    notifyListeners();
  }

  void setDescription(String description) {
    _description = description;
  }

  void setCategory(TransactionCategory category) {
    _category = category;
    notifyListeners();
  }

  void setDate(DateTime date) {
    _date = date;
    notifyListeners();
  }

  void setPaymentMethod(PaymentMethod method) {
    _paymentMethod = method;
    notifyListeners();
  }

  void setNotes(String notes) {
    _notes = notes;
  }

  List<TransactionCategory> get availableCategories {
    if (_type == TransactionType.income) {
      return [
        TransactionCategory.services,
        TransactionCategory.productSales,
        TransactionCategory.grooming,
        TransactionCategory.veterinary,
        TransactionCategory.boarding,
        TransactionCategory.other,
      ];
    } else {
      return [
        TransactionCategory.supplies,
        TransactionCategory.rent,
        TransactionCategory.salary,
        TransactionCategory.utilities,
        TransactionCategory.marketing,
        TransactionCategory.maintenance,
        TransactionCategory.taxes,
        TransactionCategory.food,
        TransactionCategory.equipment,
        TransactionCategory.other,
      ];
    }
  }

  String? validate() {
    if (_amount <= 0) return 'Informe um valor valido';
    if (_description.trim().isEmpty) return 'Informe uma descricao';
    return null;
  }

  Future<bool> save() async {
    final error = validate();
    if (error != null) return false;

    _isSaving = true;
    notifyListeners();

    final transaction = TransactionModel(
      id: _uuid.v4(),
      type: _type,
      amount: _amount,
      description: _description.trim(),
      category: _category,
      date: _date,
      paymentMethod: _paymentMethod,
      notes: _notes.trim().isEmpty ? null : _notes.trim(),
    );

    await _repository.insert(transaction);

    _isSaving = false;
    notifyListeners();
    reset();
    return true;
  }

  Future<void> deleteTransaction(String id) async {
    await _repository.delete(id);
  }

  void reset() {
    _type = TransactionType.income;
    _amount = 0;
    _description = '';
    _category = TransactionCategory.services;
    _date = DateTime.now();
    _paymentMethod = PaymentMethod.pix;
    _notes = '';
    _isSaving = false;
    notifyListeners();
  }
}
