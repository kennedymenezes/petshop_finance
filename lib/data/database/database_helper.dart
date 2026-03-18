import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'database_constants.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, DatabaseConstants.databaseName);

    return await openDatabase(
      path,
      version: DatabaseConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConstants.tableTransactions} (
        ${DatabaseConstants.colId} TEXT PRIMARY KEY,
        ${DatabaseConstants.colType} TEXT NOT NULL,
        ${DatabaseConstants.colAmount} REAL NOT NULL,
        ${DatabaseConstants.colDescription} TEXT NOT NULL,
        ${DatabaseConstants.colCategory} TEXT NOT NULL,
        ${DatabaseConstants.colDate} TEXT NOT NULL,
        ${DatabaseConstants.colPaymentMethod} TEXT NOT NULL,
        ${DatabaseConstants.colNotes} TEXT,
        ${DatabaseConstants.colCreatedAt} TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_date
      ON ${DatabaseConstants.tableTransactions} (${DatabaseConstants.colDate})
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_type
      ON ${DatabaseConstants.tableTransactions} (${DatabaseConstants.colType})
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_category
      ON ${DatabaseConstants.tableTransactions} (${DatabaseConstants.colCategory})
    ''');

    await db.execute('''
      CREATE TABLE ${DatabaseConstants.tableProfile} (
        ${DatabaseConstants.colProfileId} INTEGER PRIMARY KEY,
        ${DatabaseConstants.colName} TEXT NOT NULL,
        ${DatabaseConstants.colCnpj} TEXT,
        ${DatabaseConstants.colAddress} TEXT,
        ${DatabaseConstants.colPhone} TEXT,
        ${DatabaseConstants.colCurrency} TEXT DEFAULT 'BRL',
        ${DatabaseConstants.colFiscalDay} INTEGER DEFAULT 1,
        ${DatabaseConstants.colNotificationsEnabled} INTEGER DEFAULT 1,
        ${DatabaseConstants.colDarkTheme} INTEGER DEFAULT 0
      )
    ''');

    // Seed default profile
    await db.insert(DatabaseConstants.tableProfile, {
      DatabaseConstants.colProfileId: 1,
      DatabaseConstants.colName: 'Meu Pet Shop',
      DatabaseConstants.colCnpj: '',
      DatabaseConstants.colAddress: '',
      DatabaseConstants.colPhone: '',
      DatabaseConstants.colCurrency: 'BRL',
      DatabaseConstants.colFiscalDay: 1,
      DatabaseConstants.colNotificationsEnabled: 1,
      DatabaseConstants.colDarkTheme: 0,
    });
  }
}
