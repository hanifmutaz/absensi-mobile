import 'package:get/get.dart';
import 'package:uas_absensi/dataaccess/absensi_dataaccess.dart';
import 'package:uas_absensi/model/absensi.dart';

class AbsensiController extends GetxController {
  final AbsensiDataAccess dataAccess = AbsensiDataAccess();

  var list = <Absensi>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    var data = await dataAccess.getAll();
    list.assignAll(data);
  }

  Future<void> save(Absensi absensi) async {
    await dataAccess.save(absensi);
    await loadData();
  }

  Future<void> delete(int id) async {
    await dataAccess.delete(id);
    await loadData();
  }
}
