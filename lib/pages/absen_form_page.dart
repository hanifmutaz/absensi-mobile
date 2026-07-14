import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uas_absensi/controller/absensi_controller.dart';
import 'package:uas_absensi/controller/auth_controller.dart';
import 'package:uas_absensi/model/absensi.dart';
import 'package:uas_absensi/widgets/custom_button.dart';

class AbsenFormPage extends StatefulWidget {
  AbsenFormPage({super.key});

  @override
  State<AbsenFormPage> createState() => _AbsenFormPageState();
}

class _AbsenFormPageState extends State<AbsenFormPage> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, String> formData = {"catatan": ""};

  final AbsensiController absensiController = Get.find<AbsensiController>();
  final AuthController authController = Get.find<AuthController>();

  String fotoPath = "";
  String videoPath = "";
  double latitude = 0.0;
  double longitude = 0.0;
  bool loadingLokasi = false;

  Future<void> ambilFoto() async {
    final foto = await ImagePicker().pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    if (foto != null) {
      setState(() => fotoPath = foto.path);
    }
  }

  Future<void> rekamVideo() async {
    final video = await ImagePicker().pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 15),
    );
    if (video != null) {
      setState(() => videoPath = video.path);
    }
  }

  Future<void> ambilLokasi() async {
    setState(() => loadingLokasi = true);

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar(
        "Lokasi tidak aktif",
        "Silahkan aktifkan GPS anda",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      setState(() => loadingLokasi = false);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar(
          "Izin ditolak",
          "Aplikasi butuh izin lokasi",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        setState(() => loadingLokasi = false);
        return;
      }
    }

    var current = await Geolocator.getCurrentPosition();
    setState(() {
      latitude = current.latitude;
      longitude = current.longitude;
      loadingLokasi = false;
    });
  }

  Future<void> simpanAbsen() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    if (fotoPath.isEmpty) {
      Get.snackbar(
        "Foto belum diambil",
        "Silahkan ambil foto selfie dulu",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (latitude == 0.0) {
      Get.snackbar(
        "Lokasi belum diambil",
        "Silahkan ambil lokasi dulu",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    var now = DateTime.now();
    var user = authController.currentUser.value;

    var absensi = Absensi(
      nama: user != null ? "${user.firstName} ${user.lastName}" : "-",
      catatan: formData["catatan"]!,
      tanggal: "${now.year}-${now.month}-${now.day}",
      jam: "${now.hour}:${now.minute}:${now.second}",
      latitude: latitude,
      longitude: longitude,
      fotoPath: fotoPath,
      videoPath: videoPath,
    );

    await absensiController.save(absensi);
    Get.back();
    Get.snackbar(
      "Berhasil",
      "Absen tersimpan",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Absen Masuk")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Catatan (contoh: shift pagi)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Catatan harus diisi!";
                  }
                  return null;
                },
                onSaved: (value) => formData["catatan"] = value!,
              ),
              const SizedBox(height: 20),

              // Camera - foto
              SizedBox(
                height: 180,
                child: fotoPath.isEmpty
                    ? Container(
                        color: Colors.black12,
                        child: const Icon(Icons.person, size: 60),
                      )
                    : Image.file(File(fotoPath), fit: BoxFit.cover),
              ),
              const SizedBox(height: 8),
              CustomButton(
                label: "Ambil Foto Selfie",
                icon: Icons.camera_alt,
                onPressed: ambilFoto,
              ),
              const SizedBox(height: 20),

              // Camera - video
              Text(
                videoPath.isEmpty
                    ? "Video bukti (opsional): belum direkam"
                    : "Video bukti tersimpan: ${videoPath.split('/').last}",
              ),
              const SizedBox(height: 8),
              CustomButton(
                label: "Rekam Video Bukti",
                icon: Icons.videocam,
                color: Colors.deepPurpleAccent,
                onPressed: rekamVideo,
              ),
              const SizedBox(height: 20),

              // GPS & Location
              Text(
                latitude == 0.0
                    ? "Lokasi belum diambil"
                    : "Lokasi: $latitude, $longitude",
              ),
              const SizedBox(height: 8),
              loadingLokasi
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      label: "Ambil Lokasi Sekarang",
                      icon: Icons.my_location,
                      color: Colors.teal,
                      onPressed: ambilLokasi,
                    ),
              const SizedBox(height: 30),

              CustomButton(
                label: "SIMPAN ABSEN",
                icon: Icons.check,
                color: Colors.green,
                onPressed: simpanAbsen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
