import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/controller/absensi_controller.dart';
import 'package:uas_absensi/controller/auth_controller.dart';
import 'package:uas_absensi/pages/home_page.dart';
import 'package:uas_absensi/pages/login_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency injection global - controller dibuat sekali,
    // dipakai di semua halaman lewat Get.find().
    Get.put(AuthController());
    Get.put(AbsensiController());

    return GetMaterialApp(
      title: "UAS Absensi Karyawan",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: "/login",
      // Navigasi - named routes
      getPages: [
        GetPage(name: "/login", page: () => LoginPage()),
        GetPage(name: "/home", page: () => const HomePage()),
      ],
    );
  }
}
