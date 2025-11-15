import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("settings".tr), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title: Text("language".tr),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // TODO: open language selector
            },
          ),
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: Text("dark_mode".tr),
            trailing: Switch(
              value: Theme.of(context).brightness == Brightness.dark,
              onChanged: (v) {},
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text("about".tr),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
