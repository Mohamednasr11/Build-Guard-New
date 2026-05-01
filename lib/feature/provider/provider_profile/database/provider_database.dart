import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();
  factory DatabaseHelper() => instance;
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'provider.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE providers(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      email TEXT NOT NULL,
      phone TEXT NOT NULL,
      password TEXT NOT NULL,
      bio TEXT,
      image TEXT,
      skills TEXT,         
      about TEXT,
      profession TEXT,         
      previous_work TEXT 
        
    )
    ''');
  }

  Future<int> insertProviders(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('providers', data);
  }

  Future<List<Map<String, dynamic>>> getProviders() async {
    final db = await database;
    return await db.query('providers');
  }

  Future<int> updateProviders(Map<String, dynamic> data) async {
    final db = await database;
    return await db.update(
      'providers',
      data,
      where: 'id = ?',
      whereArgs: [data['id']],
    );
  }

  Future<int> deleteProviders(int id) async {
    final db = await database;
    return await db.delete(
      'providers',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>?> getProviderById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'providers',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }
}