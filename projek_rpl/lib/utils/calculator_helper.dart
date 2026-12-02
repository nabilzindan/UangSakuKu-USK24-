class CalculatorHelper {
  static int hitungTotal(int uangHarian, int jumlahHari) {
    return uangHarian * jumlahHari;
  }

  static String tentukanKategoriKey(int totalUang) {
    if (totalUang < 70000) {
      return 'cat_hemat';
    } else if (totalUang <= 150000) {
      return 'cat_cukup';
    } else {
      return 'cat_besar';
    }
  }

  static List<Map<String, dynamic>> buatRincianHarian(
    int uangHarian,
    int jumlahHari,
  ) {
    final List<Map<String, dynamic>> daftarRincian = [];
    int akumulasi = 0;

    for (int hari = 1; hari <= jumlahHari; hari++) {
      akumulasi += uangHarian;
      daftarRincian.add({
        'hari': hari,
        'akumulasi': akumulasi,
      });
    }
    return daftarRincian;
  }

  static String formatRupiah(int nominal) {
    String str = nominal.toString();
    String hasil = '';
    int hitung = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      hitung++;
      hasil = str[i] + hasil;
      if (hitung % 3 == 0 && i != 0) {
        hasil = '.$hasil';
      }
    }
    return 'Rp $hasil';
  }
}
