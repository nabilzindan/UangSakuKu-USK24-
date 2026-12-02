class RiwayatModel {
  final int uangHarian;
  final int jumlahHari;
  final int totalUang;
  final String kategoriKey;
  final List<Map<String, dynamic>> rincianHarian;
  final DateTime tanggal;

  RiwayatModel({
    required this.uangHarian,
    required this.jumlahHari,
    required this.totalUang,
    required this.kategoriKey,
    required this.rincianHarian,
    required this.tanggal,
  });

  Map<String, dynamic> toMap() {
    return {
      'uangHarian': uangHarian,
      'jumlahHari': jumlahHari,
      'totalUang': totalUang,
      'kategoriKey': kategoriKey,
      'rincianHarian': rincianHarian,
      'tanggal': tanggal.toIso8601String(),
    };
  }
}
