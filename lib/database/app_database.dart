import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static const _databaseName = 'miga_de_sol.db';
  Database? _database;

  Future<Database> get database async {
    final existing = _database;
    if (existing != null) return existing;

    final directory = await getApplicationSupportDirectory();
    final db = await openDatabase(
      path.join(directory.path, _databaseName),
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE photo_queue (
            asset_id TEXT PRIMARY KEY,
            file_name TEXT NOT NULL,
            created_at INTEGER NOT NULL,
            mime_type TEXT,
            status TEXT NOT NULL DEFAULT 'pending',
            attempts INTEGER NOT NULL DEFAULT 0,
            next_attempt_at INTEGER,
            last_error TEXT
          )
        ''');
        await database.execute(
          'CREATE INDEX photo_queue_status_idx ON photo_queue(status, next_attempt_at)',
        );
      },
    );
    _database = db;
    return db;
  }
}
