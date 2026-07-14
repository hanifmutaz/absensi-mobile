import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:uas_absensi/model/absensi.dart';
import 'package:video_player/video_player.dart';

class DetailAbsenPage extends StatefulWidget {
  final Absensi absensi;

  const DetailAbsenPage({super.key, required this.absensi});

  @override
  State<DetailAbsenPage> createState() => _DetailAbsenPageState();
}

class _DetailAbsenPageState extends State<DetailAbsenPage> {
  VideoPlayerController? _videoController;

  @override
  void initState() {
    super.initState();
    if (widget.absensi.videoPath.isNotEmpty) {
      _videoController = VideoPlayerController.file(
        File(widget.absensi.videoPath),
      )..initialize().then((_) => setState(() {}));
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var absensi = widget.absensi;
    return Scaffold(
      appBar: AppBar(title: Text("Detail Absen - ${absensi.nama}")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(File(absensi.fotoPath), height: 220, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text("Nama: ${absensi.nama}", style: const TextStyle(fontSize: 16)),
          Text("Catatan: ${absensi.catatan}"),
          Text("Tanggal: ${absensi.tanggal}  Jam: ${absensi.jam}"),
          const SizedBox(height: 16),

          if (_videoController != null && _videoController!.value.isInitialized) ...[
            const Text("Video bukti:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            AspectRatio(
              aspectRatio: _videoController!.value.aspectRatio,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(_videoController!),
                  IconButton(
                    iconSize: 50,
                    color: Colors.white,
                    icon: Icon(
                      _videoController!.value.isPlaying ? Icons.pause_circle : Icons.play_circle,
                    ),
                    onPressed: () {
                      setState(() {
                        _videoController!.value.isPlaying
                            ? _videoController!.pause()
                            : _videoController!.play();
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          const Text("Lokasi absen:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SizedBox(
            height: 220,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(absensi.latitude, absensi.longitude),
                zoom: 16,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId("lokasi_absen"),
                  position: LatLng(absensi.latitude, absensi.longitude),
                  infoWindow: InfoWindow(title: absensi.nama, snippet: absensi.catatan),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}
