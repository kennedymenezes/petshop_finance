import 'package:flutter/material.dart';

enum PaymentMethod {
  pix,
  creditCard,
  debitCard,
  cash,
  bankTransfer,
  boleto;

  String get label {
    switch (this) {
      case PaymentMethod.pix:
        return 'PIX';
      case PaymentMethod.creditCard:
        return 'Cartao Credito';
      case PaymentMethod.debitCard:
        return 'Cartao Debito';
      case PaymentMethod.cash:
        return 'Dinheiro';
      case PaymentMethod.bankTransfer:
        return 'Transferencia';
      case PaymentMethod.boleto:
        return 'Boleto';
    }
  }

  String get dbValue => name;

  Color get color {
    switch (this) {
      case PaymentMethod.pix:
        return const Color(0xFF00BFA5);
      case PaymentMethod.creditCard:
        return const Color(0xFF7C4DFF);
      case PaymentMethod.debitCard:
        return const Color(0xFF448AFF);
      case PaymentMethod.cash:
        return const Color(0xFF4CAF50);
      case PaymentMethod.bankTransfer:
        return const Color(0xFFFF9100);
      case PaymentMethod.boleto:
        return const Color(0xFF78909C);
    }
  }

  IconData get icon {
    switch (this) {
      case PaymentMethod.pix:
        return Icons.pix;
      case PaymentMethod.creditCard:
        return Icons.credit_card;
      case PaymentMethod.debitCard:
        return Icons.credit_card;
      case PaymentMethod.cash:
        return Icons.money;
      case PaymentMethod.bankTransfer:
        return Icons.account_balance;
      case PaymentMethod.boleto:
        return Icons.receipt_long;
    }
  }

  static PaymentMethod fromDb(String value) {
    return PaymentMethod.values.firstWhere(
      (e) => e.name == value,
      orElse: () => PaymentMethod.cash,
    );
  }
}
