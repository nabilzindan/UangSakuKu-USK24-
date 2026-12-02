import 'package:flutter/material.dart';
import '../models/riwayat_model.dart';
import '../utils/app_strings.dart';
import '../utils/calculator_helper.dart';

class DetailHasilScreen extends StatelessWidget {
  final RiwayatModel hasil;
  final String currentLang;

  const DetailHasilScreen({
    super.key,
    required this.hasil,
    required this.currentLang,
  });

  Color _getCategoryColor(String key) {
    if (key == 'cat_hemat') return Colors.green;
    if (key == 'cat_cukup') return Colors.blue;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final kategoriText = AppStrings.get(currentLang, hasil.kategoriKey);
    final badgeColor = _getCategoryColor(hasil.kategoriKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get(currentLang, 'result_title')),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Text(AppStrings.get(currentLang, 'total_pocket')),
                        const SizedBox(height: 8),
                        Text(
                          CalculatorHelper.formatRupiah(hasil.totalUang),
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: badgeColor),
                          ),
                          child: Text(
                            '${AppStrings.get(currentLang, 'category')}: $kategoriText',
                            style: TextStyle(
                              color: badgeColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppStrings.get(currentLang, 'daily_breakdown'),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    itemCount: hasil.rincianHarian.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = hasil.rincianHarian[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text('${item['hari']}'),
                        ),
                        title: Text(
                          currentLang == 'ja'
                              ? '${item['hari']}${AppStrings.get(currentLang, 'day')}'
                              : '${AppStrings.get(currentLang, 'day')}${item['hari']}',
                        ),
                        trailing: Text(
                          CalculatorHelper.formatRupiah(item['akumulasi'] ?? 0),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: Text(AppStrings.get(currentLang, 'back_calc')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
