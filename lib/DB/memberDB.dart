import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class MemberDB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'membership.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE memberships(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT,
            price TEXT,
            purchasedAt TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insertMembership(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('memberships', data);
  }

  static Future<List<Map<String, dynamic>>> getMemberships() async {
    final db = await database;
    return await db.query('memberships');
  }
}
