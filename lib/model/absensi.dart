class Absensi {
  int id;
  String nama;
  String catatan;
  String tanggal;
  String jam;
  double latitude;
  double longitude;
  String fotoPath;
  String videoPath;

  Absensi({
    this.id = 0,
    required this.nama,
    required this.catatan,
    required this.tanggal,
    required this.jam,
    required this.latitude,
    required this.longitude,
    required this.fotoPath,
    this.videoPath = "",
  });

  static Absensi fromMap(Map<String, dynamic> map) {
    return Absensi(
      id: map["id"],
      nama: map["nama"],
      catatan: map["catatan"],
      tanggal: map["tanggal"],
      jam: map["jam"],
      latitude: map["latitude"],
      longitude: map["longitude"],
      fotoPath: map["fotoPath"],
      videoPath: map["videoPath"] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "nama": nama,
      "catatan": catatan,
      "tanggal": tanggal,
      "jam": jam,
      "latitude": latitude,
      "longitude": longitude,
      "fotoPath": fotoPath,
      "videoPath": videoPath,
    };
  }
}
