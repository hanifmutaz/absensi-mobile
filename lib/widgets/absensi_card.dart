import 'dart:io';

import 'package:flutter/material.dart';
import 'package:uas_absensi/model/absensi.dart';

// Widget Component - kartu riwayat absen, dipakai di ListView Riwayat.
class AbsensiCard extends StatelessWidget {
  final Absensi absensi;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const AbsensiCard({
    super.key,
    required this.absensi,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(absensi.fotoPath),
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(absensi.nama),
        subtitle: Text("${absensi.tanggal}  ${absensi.jam}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
