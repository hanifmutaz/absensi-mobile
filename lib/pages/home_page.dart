import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/controller/auth_controller.dart';
import 'package:uas_absensi/pages/beranda_tab.dart';
import 'package:uas_absensi/pages/riwayat_page.dart';
import 'package:uas_absensi/pages/map_page.dart';

// Navigasi - BottomNavigationBar buat pindah antar 3 tab utama,
// selain itu ada juga Get.to / Get.toNamed buat pindah ke halaman
// form absen dan detail (lihat riwayat_page.dart & beranda_tab.dart).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final pages = const [BerandaTab(), RiwayatPage(), MapPage()];

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Absensi Karyawan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authController.logout,
          ),
        ],
      ),
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Riwayat"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Peta"),
        ],
      ),
    );
  }
}
