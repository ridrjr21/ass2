import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;

    _database = await openDatabase(
      join(await getDatabasesPath(), 'jurix.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE comments(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          film_id INTEGER,
          username TEXT,
          comment TEXT,
          created_at TEXT
        )
        ''');

        await db.execute('''
        CREATE TABLE ratings(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          film_id INTEGER,
          username TEXT,
          rating REAL
        )
        ''');
      },
    );

    return _database!;
  }
}