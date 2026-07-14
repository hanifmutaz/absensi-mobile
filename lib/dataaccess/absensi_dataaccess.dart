import 'package:uas_absensi/dataaccess/database_provider.dart';
import 'package:uas_absensi/model/absensi.dart';

class AbsensiDataAccess {
  Future<List<Absensi>> getAll() async {
    var db = await DatabaseProvider.getDatabase();
    var result = await db.query("absensi", orderBy: "id DESC");
    return result.map((e) => Absensi.fromMap(e)).toList();
  }

  Future<void> save(Absensi absensi) async {
    var db = await DatabaseProvider.getDatabase();
    if (absensi.id == 0) {
      await db.insert("absensi", absensi.toMap()..remove("id"));
    } else {
      await db.update(
        "absensi",
        absensi.toMap(),
        where: "id = ?",
        whereArgs: [absensi.id],
      );
    }
  }

  Future<void> delete(int id) async {
    var db = await DatabaseProvider.getDatabase();
    await db.delete("absensi", where: "id = ?", whereArgs: [id]);
  }
}
