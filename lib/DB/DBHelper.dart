import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'movie_booking.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Create bookedSeats table
        await db.execute('''
          CREATE TABLE bookedSeats(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            movie TEXT,
            time TEXT,
            seat TEXT
          )
        ''');
      },
    );
  }

  // Insert seat
  static Future<void> insertSeat(String movie, String time, String seat) async {
    final db = await database;
    await db.insert(
      'bookedSeats',
      {'movie': movie, 'time': time, 'seat': seat},
      conflictAlgorithm: ConflictAlgorithm.ignore, // avoid duplicates
    );
  }

  // Get booked seats
  static Future<List<String>> getBookedSeats(String movie, String time) async {
    final db = await database;
    final result = await db.query(
      'bookedSeats',
      where: 'movie = ? AND time = ?',
      whereArgs: [movie, time],
    );
    return result.map((e) => e['seat'] as String).toList();
  }
}
