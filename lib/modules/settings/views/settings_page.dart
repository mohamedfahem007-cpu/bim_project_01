import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bim/modules/settings/views/language_selector_view.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(title: Text('Settings'.tr), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          // 🔹 قسم اللغة
          const LanguageSelectorView(),
          const Divider(),

          // 🔹 الوضع الداكن / الفاتح
          Obx(
            () => SwitchListTile(
              value: controller.isDarkMode.value,
              title: Text('Dark Mode'.tr),
              secondary: Icon(
                controller.isDarkMode.value
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
              ),
              onChanged: (value) {
                controller.toggleTheme(value);
              },
            ),
          ),
          const Divider(),

          // 🔹 زر "About App"
          ListTile(
            leading: const Icon(Icons.info_outline_rounded),
            title: Text('About App'.tr),
            trailing: const Icon(Icons.keyboard_arrow_right_rounded),
            onTap: () => controller.showAboutDialog(context),
          ),
        ],
      ),
    );
  }
}
