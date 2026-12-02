import 'package:flutter/material.dart';
import '../utils/app_strings.dart';
import 'main_menu_screen.dart';

class BerandaScreen extends StatelessWidget {
  final String currentLang;
  final bool isDarkMode;
  final Function(String) onLanguageChanged;
  final Function(bool) onThemeChanged;

  const BerandaScreen({
    super.key,
    required this.currentLang,
    required this.isDarkMode,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colors.surface, colors.primaryContainer.withValues(alpha: 0.35)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 164,
                      height: 205,
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: colors.primary.withValues(alpha: 0.25),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Image.asset('logo apk.png', fit: BoxFit.contain),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      AppStrings.get(currentLang, 'app_title'),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppStrings.get(currentLang, 'welcome_sub'),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 36),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MainMenuScreen(
                                currentLang: currentLang,
                                isDarkMode: isDarkMode,
                                onLanguageChanged: onLanguageChanged,
                                onThemeChanged: onThemeChanged,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: Text(
                          AppStrings.get(currentLang, 'start_btn'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
