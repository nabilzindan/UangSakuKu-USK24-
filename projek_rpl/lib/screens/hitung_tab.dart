import 'package:flutter/material.dart';
import '../models/riwayat_model.dart';
import '../utils/app_strings.dart';
import '../utils/calculator_helper.dart';
import 'detail_hasil_screen.dart';

class HitungTab extends StatefulWidget {
  final String currentLang;
  final Function(RiwayatModel) onSimpanRiwayat;

  const HitungTab({
    super.key,
    required this.currentLang,
    required this.onSimpanRiwayat,
  });

  @override
  State<HitungTab> createState() => _HitungTabState();
}

class _HitungTabState extends State<HitungTab> {
  final TextEditingController _uangController = TextEditingController();
  final TextEditingController _hariController = TextEditingController();
  String? _pesanError;

  void _prosesHitung() {
    final rawUang = _uangController.text.trim();
    final rawHari = _hariController.text.trim();

    if (rawUang.isEmpty || rawHari.isEmpty) {
      setState(() => _pesanError = AppStrings.get(widget.currentLang, 'err_empty'));
      return;
    }

    final uangHarian = int.tryParse(rawUang);
    final jumlahHari = int.tryParse(rawHari);

    if (uangHarian == null || jumlahHari == null || uangHarian <= 0 || jumlahHari <= 0) {
      setState(() => _pesanError = AppStrings.get(widget.currentLang, 'err_invalid'));
      return;
    }

    setState(() => _pesanError = null);

    final total = CalculatorHelper.hitungTotal(uangHarian, jumlahHari);
    final hasilBaru = RiwayatModel(
      uangHarian: uangHarian,
      jumlahHari: jumlahHari,
      totalUang: total,
      kategoriKey: CalculatorHelper.tentukanKategoriKey(total),
      rincianHarian: CalculatorHelper.buatRincianHarian(uangHarian, jumlahHari),
      tanggal: DateTime.now(),
    );

    widget.onSimpanRiwayat(hasilBaru);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailHasilScreen(hasil: hasilBaru, currentLang: widget.currentLang),
      ),
    );
  }

  @override
  void dispose() {
    _uangController.dispose();
    _hariController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, colors.tertiary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppStrings.get(widget.currentLang, 'welcome_sub'),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.savings_rounded, color: colors.onPrimary, size: 48),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _uangController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: AppStrings.get(widget.currentLang, 'daily_money'),
                          hintText: '15000',
                          filled: true,
                          prefixIcon: const Icon(Icons.payments_outlined),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _hariController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _prosesHitung(),
                        decoration: InputDecoration(
                          labelText: AppStrings.get(widget.currentLang, 'days_count'),
                          hintText: '7',
                          filled: true,
                          prefixIcon: const Icon(Icons.calendar_today_outlined),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                      if (_pesanError != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colors.errorContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.error_outline, color: colors.error),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _pesanError!,
                                  style: TextStyle(color: colors.onErrorContainer),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: _prosesHitung,
                          icon: const Icon(Icons.auto_graph_rounded),
                          label: Text(AppStrings.get(widget.currentLang, 'calc_btn')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
