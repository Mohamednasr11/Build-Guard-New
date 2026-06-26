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
    return await openDatabase(
      path,
      version: 3, 
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // جدول المهندسين
    await db.execute('''
    CREATE TABLE providers(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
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

    // جدول الحجوزات
    await db.execute('''
    CREATE TABLE bookings(
      id TEXT PRIMARY KEY,
      providerId TEXT NOT NULL,
      userName TEXT NOT NULL,
      serviceType TEXT NOT NULL,
      status TEXT NOT NULL,
      date TEXT NOT NULL,
      location TEXT,
      notes TEXT,
      FOREIGN KEY (providerId) REFERENCES providers (email) ON DELETE CASCADE
    )
    ''');

    // جدول الإشعارات
    await db.execute('''
    CREATE TABLE notifications(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      message TEXT NOT NULL,
      type TEXT NOT NULL,
      isRead INTEGER DEFAULT 0,
      createdAt TEXT NOT NULL
    )
    ''');

    await db.execute('CREATE INDEX idx_providers_email ON providers(email)');
    await db.execute('CREATE INDEX idx_bookings_provider ON bookings(providerId)');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _upgradeToV2(db);
    }
    if (oldVersion < 3) {
      await db.execute('''
      CREATE TABLE IF NOT EXISTS bookings(
        id TEXT PRIMARY KEY,
        providerId TEXT NOT NULL,
        userName TEXT NOT NULL,
        serviceType TEXT NOT NULL,
        status TEXT NOT NULL,
        date TEXT NOT NULL,
        location TEXT,
        notes TEXT
      )
      ''');

      await db.execute('''
      CREATE TABLE IF NOT EXISTS notifications(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        type TEXT NOT NULL,
        isRead INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL
      )
      ''');
      
      await db.execute('CREATE INDEX IF NOT EXISTS idx_bookings_provider ON bookings(providerId)');
    }
  }

  Future<int> updateProviderByEmail(
      Map<String, dynamic> data,
      String email,
      ) async {
    final db = await database;
    return await db.update(
      'providers',
      data,
      where: 'email = ?',
      whereArgs: [email],
    );
  }

  Future<void> _upgradeToV2(Database db) async {
    await db.execute('ALTER TABLE providers RENAME TO providers_old');
    await db.execute('''
    CREATE TABLE providers(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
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
    await db.execute('''
    INSERT OR IGNORE INTO providers (id, name, email, phone, password, bio, image, skills, about, profession, previous_work)
    SELECT id, name, email, phone, password, bio, image, skills, about, profession, previous_work FROM providers_old
    ''');
    await db.execute('DROP TABLE providers_old');
    await db.execute('CREATE INDEX idx_providers_email ON providers(email)');
  }

  // --- دوال الحجوزات (Bookings) ---

  Future<int> insertBooking(Map<String, dynamic> booking) async {
    final db = await database;
    return await db.insert('bookings', booking, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getBookingsByProvider(String providerId) async {
    final db = await database;
    return await db.query('bookings', where: 'providerId = ?', whereArgs: [providerId]);
  }

  // --- دوال الإشعارات (Notifications) ---

  Future<int> insertNotification(String title, String message, String type) async {
    final db = await database;
    return await db.insert('notifications', {
      'title': title,
      'message': message,
      'type': type,
      'isRead': 0,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getNotifications() async {
    final db = await database;
    return await db.query('notifications', orderBy: 'createdAt DESC');
  }

  // --- دالة إنشاء مستخدم اختبار (Seed Data) ---

  Future<void> seedTestData() async {
      // 1. إضافة مهندس اختبار
    await insertProviders({
      'name': 'Test Engineer',
      'email': 'test@buildguard.com',
      'phone': '0123456789',
      'password': 'hashed_password_123', // في الإنتاج يجب التشفير
      'profession': 'Structural Engineer',
      'bio': 'Test account for production environment simulation.',
    });

    // 2. إضافة حجز تجريبي
    await insertBooking({
      'id': 'BK-001',
      'providerId': 'test@buildguard.com',
      'userName': 'Ahmed Citizen',
      'serviceType': 'Home Inspection',
      'status': 'Pending',
      'date': '2024-05-15',
      'location': 'Cairo, Egypt',
    });

    // 3. إضافة إشعار تجريبي
    await insertNotification(
      'New Request',
      'You have a new inspection request from Ahmed.',
      'booking'
    );
  }

  Future<int> insertProviders(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('providers', data, conflictAlgorithm: ConflictAlgorithm.replace);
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

  Future<Map<String, dynamic>?> getProviderByEmail(String email) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'providers',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }
}