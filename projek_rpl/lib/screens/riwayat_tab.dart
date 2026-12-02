import 'package:flutter/material.dart';
import '../models/riwayat_model.dart';
import '../utils/app_strings.dart';
import '../utils/calculator_helper.dart';
import 'detail_hasil_screen.dart';

class RiwayatTab extends StatelessWidget {
  final List<RiwayatModel> daftarRiwayat;
  final String currentLang;
  final VoidCallback onHapusRiwayat;

  const RiwayatTab({
    super.key,
    required this.daftarRiwayat,
    required this.currentLang,
    required this.onHapusRiwayat,
  });

  @override
  Widget build(BuildContext context) {
    if (daftarRiwayat.isEmpty) {
      return Center(
        child: Text(AppStrings.get(currentLang, 'no_history')),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: onHapusRiwayat,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: Text(AppStrings.get(currentLang, 'clear_history')),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: daftarRiwayat.length,
                itemBuilder: (context, index) {
                  final item = daftarRiwayat[index];
                  final katText = AppStrings.get(currentLang, item.kategoriKey);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(
                        CalculatorHelper.formatRupiah(item.totalUang),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${CalculatorHelper.formatRupiah(item.uangHarian)} x ${item.jumlahHari} hari • $katText',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailHasilScreen(
                              hasil: item,
                              currentLang: currentLang,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
