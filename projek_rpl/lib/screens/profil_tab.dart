import 'package:flutter/material.dart';
import '../utils/app_strings.dart';

class ProfilTab extends StatelessWidget {
  final String currentLang;
  final bool isDarkMode;
  final String profileName;
  final String schoolName;
  final Function(String, String) onProfileChanged;
  final Function(String) onLanguageChanged;
  final Function(bool) onThemeChanged;

  const ProfilTab({
    super.key,
    required this.currentLang,
    required this.isDarkMode,
    required this.profileName,
    required this.schoolName,
    required this.onProfileChanged,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  Future<void> _editProfile(BuildContext context) async {
    final nameController = TextEditingController(text: profileName);
    final schoolController = TextEditingController(text: schoolName);

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.get(currentLang, 'edit_profile')),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: AppStrings.get(currentLang, 'profile_name'),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: schoolController,
                decoration: InputDecoration(
                  labelText: AppStrings.get(currentLang, 'school_label'),
                  prefixIcon: const Icon(Icons.school_outlined),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppStrings.get(currentLang, 'cancel')),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.save_outlined),
            label: Text(AppStrings.get(currentLang, 'save')),
          ),
        ],
      ),
    );

    if (result == true) {
      onProfileChanged(nameController.text, schoolController.text);
    }
    nameController.dispose();
    schoolController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primaryContainer, colors.secondaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: colors.surface,
                    child: Text(
                      profileName.isEmpty ? '?' : profileName.characters.first.toUpperCase(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profileName,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          schoolName,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.get(currentLang, 'student_role'),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.edit_outlined)),
                    title: Text(AppStrings.get(currentLang, 'edit_profile')),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _editProfile(context),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: Text(AppStrings.get(currentLang, 'theme_mode')),
                    secondary: Icon(isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
                    value: isDarkMode,
                    onChanged: onThemeChanged,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.language_rounded)),
                    title: Text(AppStrings.get(currentLang, 'language')),
                    trailing: DropdownButton<String>(
                      value: currentLang,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'id', child: Text('Indonesia')),
                        DropdownMenuItem(value: 'en', child: Text('English')),
                        DropdownMenuItem(value: 'ja', child: Text('日本語')),
                      ],
                      onChanged: (value) {
                        if (value != null) onLanguageChanged(value);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
