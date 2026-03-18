enum FilterType {
  all,
  income,
  expense,
  thisMonth;

  String get label {
    switch (this) {
      case FilterType.all:
        return 'Todas';
      case FilterType.income:
        return 'Receitas';
      case FilterType.expense:
        return 'Despesas';
      case FilterType.thisMonth:
        return 'Este mes';
    }
  }
}
