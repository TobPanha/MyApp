import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class MovieDB {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'movies.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE movies (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            posterUrl TEXT,
            rate TEXT,
            trailer TEXT,
            actors TEXT,
            director TEXT,
            release TEXT,
            time TEXT,
            type TEXT,
            plans TEXT
          )
        ''');
      },
    );
    return _database!;
  }

  // ✅ Insert new movie safely (auto ID + duplicate prevention)
  static Future<int> insertMovie(Map<String, dynamic> movie) async {
    final db = await database;

    // Remove 'id' if it exists to avoid constraint errors
    movie.remove('id');

    // Optional: prevent duplicate by title
    final existing = await db.query(
      'movies',
      where: 'title = ?',
      whereArgs: [movie['title']],
    );

    if (existing.isNotEmpty) {
      // Movie already exists, return existing ID
      return existing.first['id'] as int;
    }

    // Insert new movie
    return await db.insert('movies', movie);
  }

  // ✅ Get all movies
  static Future<List<Map<String, dynamic>>> getMovies() async {
    final db = await database;
    return await db.query('movies', orderBy: 'id DESC');
  }

  // ✅ Delete movie by ID
  static Future<int> deleteMovie(int id) async {
    final db = await database;
    return await db.delete('movies', where: 'id = ?', whereArgs: [id]);
  }

  // ✅ Clear all movies (optional helper)
  static Future<void> clearAll() async {
    final db = await database;
    await db.delete('movies');
  }
}
