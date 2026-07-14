import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:uas_absensi/controller/absensi_controller.dart';

// GPS & Location - halaman peta menampilkan lokasi kantor,
class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final Completer<GoogleMapController> _completer = Completer();

  // ganti dengan koordinat kantor/kampus sebenarnya
  final kantorPosition = const CameraPosition(
    target: LatLng(-6.2352, 107.0029),
    zoom: 15,
  );

  Future<void> goCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar(
        "Lokasi tidak aktif",
        "Silahkan aktifkan GPS anda",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    var current = await Geolocator.getCurrentPosition();
    final controller = await _completer.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(current.latitude, current.longitude),
          zoom: 17,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final absensiController = Get.find<AbsensiController>();

    return Obx(() {
      final markers = absensiController.list.map((absensi) {
        return Marker(
          markerId: MarkerId("absen_${absensi.id}"),
          position: LatLng(absensi.latitude, absensi.longitude),
          infoWindow: InfoWindow(title: absensi.nama, snippet: absensi.tanggal),
        );
      }).toSet();

      return Stack(
        children: [
          GoogleMap(
            initialCameraPosition: kantorPosition,
            markers: markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            onMapCreated: (controller) => _completer.complete(controller),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              onPressed: goCurrentLocation,
              child: const Icon(Icons.my_location),
            ),
          ),
        ],
      );
    });
  }
}
