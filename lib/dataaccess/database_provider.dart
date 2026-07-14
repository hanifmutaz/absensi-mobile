import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  static Database? _db;

  static Future<Database> getDatabase() async {
    if (_db != null) {
      return _db!;
    }
    var directory = await getApplicationDocumentsDirectory();
    String path = "${directory.path}/absensi.db";

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE absensi(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            catatan TEXT,
            tanggal TEXT,
            jam TEXT,
            latitude REAL,
            longitude REAL,
            fotoPath TEXT,
            videoPath TEXT
          )
        ''');
      },
    );
    return _db!;
  }
}
