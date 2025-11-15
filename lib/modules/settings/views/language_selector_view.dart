import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageSelectorView extends StatelessWidget {
  const LanguageSelectorView({super.key});

  @override
  Widget build(BuildContext context) {
    final langs = [
      {'code': 'ar', 'name': 'العربية', 'flag': '🇪🇬'},
      {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
      {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
      {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
      {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
      {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
    ];

    final currentLocale = Get.locale?.languageCode ?? 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text('language_selector_title'.tr),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        separatorBuilder: (_, __) => const Divider(),
        itemCount: langs.length,
        itemBuilder: (context, index) {
          final lang = langs[index];
          final isSelected = currentLocale == lang['code'];
          return ListTile(
            leading: Text(lang['flag']!, style: const TextStyle(fontSize: 28)),
            title: Text(lang['name']!),
            trailing: isSelected
                ? const Icon(Icons.check_circle, color: Colors.green)
                : null,
            onTap: () {
              final locale = Locale(lang['code']!);
              Get.updateLocale(locale);
              Get.snackbar(
                'language_selected'.tr,
                'language_changed_success'.tr,
                backgroundColor: Colors.green.shade600,
                colorText: Colors.white,
                snackPosition: SnackPosition.BOTTOM,
                margin: const EdgeInsets.all(16),
              );
            },
          );
        },
      ),
    );
  }
}
