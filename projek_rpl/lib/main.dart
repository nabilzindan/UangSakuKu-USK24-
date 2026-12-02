import 'package:flutter/material.dart';
import 'screens/beranda_screen.dart';

void main() {
  runApp(const UangSakuApp());
}

class UangSakuApp extends StatefulWidget {
  const UangSakuApp({super.key});

  @override
  State<UangSakuApp> createState() => _UangSakuAppState();
}

class _UangSakuAppState extends State<UangSakuApp> {
  bool _isDarkMode = false;
  String _currentLang = 'id';

  void _ubahTema(bool value) {
    setState(() => _isDarkMode = value);
  }

  void _ubahBahasa(String langCode) {
    setState(() => _currentLang = langCode);
  }

  ThemeData _lightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF167D6D),
      brightness: Brightness.light,
    );
    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFFF5F8F7),
      cardTheme: base.cardTheme.copyWith(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: Colors.white,
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        filled: true,
        fillColor: const Color(0xFFF0F5F3),
      ),
    );
  }

  ThemeData _darkTheme() {
    final base = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF167D6D),
      brightness: Brightness.dark,
    );
    return base.copyWith(
      cardTheme: base.cardTheme.copyWith(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USK_Absen24',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: _lightTheme(),
      darkTheme: _darkTheme(),
      home: BerandaScreen(
        currentLang: _currentLang,
        isDarkMode: _isDarkMode,
        onLanguageChanged: _ubahBahasa,
        onThemeChanged: _ubahTema,
      ),
    );
  }
}
