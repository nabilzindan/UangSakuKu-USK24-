import 'package:flutter/material.dart';
import '../models/riwayat_model.dart';
import '../utils/app_strings.dart';
import 'hitung_tab.dart';
import 'riwayat_tab.dart';
import 'profil_tab.dart';

class MainMenuScreen extends StatefulWidget {
  final String currentLang;
  final bool isDarkMode;
  final Function(String) onLanguageChanged;
  final Function(bool) onThemeChanged;

  const MainMenuScreen({
    super.key,
    required this.currentLang,
    required this.isDarkMode,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  int _selectedIndex = 0;
  late String _currentLang;
  late bool _isDarkMode;
  String _profileName = '';
  String _schoolName = '';
  bool _profileUpdated = false;
  final List<RiwayatModel> _daftarRiwayat = [];

  @override
  void initState() {
    super.initState();
    _currentLang = widget.currentLang;
    _isDarkMode = widget.isDarkMode;
    _schoolName = AppStrings.get(_currentLang, 'school_name');
  }

  @override
  void didUpdateWidget(covariant MainMenuScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentLang != widget.currentLang) {
      _currentLang = widget.currentLang;
      if (!_profileUpdated) {
        _schoolName = AppStrings.get(_currentLang, 'school_name');
      }
    }
    if (oldWidget.isDarkMode != widget.isDarkMode) {
      _isDarkMode = widget.isDarkMode;
    }
  }

  void _ubahBahasa(String lang) {
    setState(() {
      _currentLang = lang;
      if (!_profileUpdated) {
        _schoolName = AppStrings.get(lang, 'school_name');
      }
    });
    widget.onLanguageChanged(lang);
  }

  void _ubahTema(bool value) {
    setState(() => _isDarkMode = value);
    widget.onThemeChanged(value);
  }

  void _ubahProfil(String name, String school) {
    setState(() {
      _profileUpdated = true;
      _profileName = name.trim();
      _schoolName = school.trim();
    });
  }

  void _tambahRiwayat(RiwayatModel item) {
    setState(() => _daftarRiwayat.insert(0, item));
  }

  void _hapusSemuaRiwayat() {
    setState(() => _daftarRiwayat.clear());
  }

  @override
  Widget build(BuildContext context) {
    final halamanTab = <Widget>[
      HitungTab(
        currentLang: _currentLang,
        onSimpanRiwayat: _tambahRiwayat,
      ),
      RiwayatTab(
        daftarRiwayat: _daftarRiwayat,
        currentLang: _currentLang,
        onHapusRiwayat: _hapusSemuaRiwayat,
      ),
      ProfilTab(
        currentLang: _currentLang,
        isDarkMode: _isDarkMode,
        profileName: _profileName.isEmpty
          ? AppStrings.get(_currentLang, 'profile_default')
          : _profileName,
        schoolName: _schoolName,
        onProfileChanged: _ubahProfil,
        onLanguageChanged: _ubahBahasa,
        onThemeChanged: _ubahTema,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset('logo apk.png', fit: BoxFit.contain),
            ),
            const SizedBox(width: 10),
            Text(AppStrings.get(_currentLang, 'app_title')),
          ],
        ),
        actions: [
          IconButton(
            tooltip: _isDarkMode ? 'Light mode' : 'Dark mode',
            icon: Icon(_isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: () => _ubahTema(!_isDarkMode),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.translate_rounded),
            onSelected: _ubahBahasa,
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'id', child: Text('🇮🇩  Indonesia')),
              PopupMenuItem(value: 'en', child: Text('🇬🇧  English')),
              PopupMenuItem(value: 'ja', child: Text('🇯🇵  日本語')),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        child: halamanTab[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calculate_outlined),
            selectedIcon: const Icon(Icons.calculate),
            label: AppStrings.get(_currentLang, 'tab_calc'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_outlined),
            selectedIcon: const Icon(Icons.history),
            label: AppStrings.get(_currentLang, 'tab_history'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: AppStrings.get(_currentLang, 'tab_profile'),
          ),
        ],
      ),
    );
  }
}
