import 'package:flutter/material.dart';

enum TransactionCategory {
  // Income categories
  services,
  productSales,
  grooming,
  veterinary,
  boarding,
  other,

  // Expense categories
  supplies,
  rent,
  salary,
  utilities,
  marketing,
  maintenance,
  taxes,
  food,
  equipment;

  String get label {
    switch (this) {
      case TransactionCategory.services:
        return 'Servicos';
      case TransactionCategory.productSales:
        return 'Venda de Produtos';
      case TransactionCategory.grooming:
        return 'Banho e Tosa';
      case TransactionCategory.veterinary:
        return 'Veterinario';
      case TransactionCategory.boarding:
        return 'Hospedagem';
      case TransactionCategory.other:
        return 'Outros';
      case TransactionCategory.supplies:
        return 'Suprimentos';
      case TransactionCategory.rent:
        return 'Aluguel';
      case TransactionCategory.salary:
        return 'Salarios';
      case TransactionCategory.utilities:
        return 'Utilidades';
      case TransactionCategory.marketing:
        return 'Marketing';
      case TransactionCategory.maintenance:
        return 'Manutencao';
      case TransactionCategory.taxes:
        return 'Impostos';
      case TransactionCategory.food:
        return 'Alimentacao';
      case TransactionCategory.equipment:
        return 'Equipamentos';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.services:
        return Icons.pets;
      case TransactionCategory.productSales:
        return Icons.shopping_bag;
      case TransactionCategory.grooming:
        return Icons.content_cut;
      case TransactionCategory.veterinary:
        return Icons.medical_services;
      case TransactionCategory.boarding:
        return Icons.hotel;
      case TransactionCategory.other:
        return Icons.more_horiz;
      case TransactionCategory.supplies:
        return Icons.inventory;
      case TransactionCategory.rent:
        return Icons.home;
      case TransactionCategory.salary:
        return Icons.people;
      case TransactionCategory.utilities:
        return Icons.bolt;
      case TransactionCategory.marketing:
        return Icons.campaign;
      case TransactionCategory.maintenance:
        return Icons.build;
      case TransactionCategory.taxes:
        return Icons.receipt;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.equipment:
        return Icons.construction;
    }
  }

  Color get color {
    switch (this) {
      case TransactionCategory.services:
        return const Color(0xFF4CAF50);
      case TransactionCategory.productSales:
        return const Color(0xFF2196F3);
      case TransactionCategory.grooming:
        return const Color(0xFF9C27B0);
      case TransactionCategory.veterinary:
        return const Color(0xFFE91E63);
      case TransactionCategory.boarding:
        return const Color(0xFF00BCD4);
      case TransactionCategory.other:
        return const Color(0xFF607D8B);
      case TransactionCategory.supplies:
        return const Color(0xFFFF9800);
      case TransactionCategory.rent:
        return const Color(0xFF795548);
      case TransactionCategory.salary:
        return const Color(0xFF3F51B5);
      case TransactionCategory.utilities:
        return const Color(0xFFFFC107);
      case TransactionCategory.marketing:
        return const Color(0xFFFF5722);
      case TransactionCategory.maintenance:
        return const Color(0xFF009688);
      case TransactionCategory.taxes:
        return const Color(0xFF9E9E9E);
      case TransactionCategory.food:
        return const Color(0xFFCDDC39);
      case TransactionCategory.equipment:
        return const Color(0xFF8BC34A);
    }
  }

  String get dbValue => name;

  static TransactionCategory fromDb(String value) {
    return TransactionCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionCategory.other,
    );
  }
}
