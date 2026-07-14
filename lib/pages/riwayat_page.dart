import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/controller/absensi_controller.dart';
import 'package:uas_absensi/pages/detail_absen_page.dart';
import 'package:uas_absensi/widgets/absensi_card.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  Future<void> confirmDelete(AbsensiController controller, int id) async {
    bool confirm = await Get.dialog(
      AlertDialog(
        title: const Text("Hapus data"),
        content: const Text("Hapus riwayat absen ini?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
    if (confirm) {
      await controller.delete(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AbsensiController>();

    return Obx(() {
      if (controller.list.isEmpty) {
        return const Center(child: Text("Belum ada riwayat absen"));
      }
      // List View - riwayat absen tersimpan lokal (SQLite)
      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: controller.list.length,
        itemBuilder: (context, index) {
          var absensi = controller.list[index];
          return AbsensiCard(
            absensi: absensi,
            // Navigasi - pindah ke halaman detail sambil kirim data
            onTap: () => Get.to(() => DetailAbsenPage(absensi: absensi)),
            onDelete: () => confirmDelete(controller, absensi.id),
          );
        },
      );
    });
  }
}
