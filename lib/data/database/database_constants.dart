class DatabaseConstants {
  DatabaseConstants._();

  static const String databaseName = 'petshop_finance.db';
  static const int databaseVersion = 1;

  // Transactions table
  static const String tableTransactions = 'transactions';
  static const String colId = 'id';
  static const String colType = 'type';
  static const String colAmount = 'amount';
  static const String colDescription = 'description';
  static const String colCategory = 'category';
  static const String colDate = 'date';
  static const String colPaymentMethod = 'payment_method';
  static const String colNotes = 'notes';
  static const String colCreatedAt = 'created_at';

  // Profile table
  static const String tableProfile = 'profile';
  static const String colProfileId = 'id';
  static const String colName = 'name';
  static const String colCnpj = 'cnpj';
  static const String colAddress = 'address';
  static const String colPhone = 'phone';
  static const String colCurrency = 'currency';
  static const String colFiscalDay = 'fiscal_day';
  static const String colNotificationsEnabled = 'notifications_enabled';
  static const String colDarkTheme = 'dark_theme';
}
