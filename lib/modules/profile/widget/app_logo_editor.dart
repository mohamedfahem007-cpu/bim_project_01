import 'package:flutter/material.dart';

class AppLogoEditor extends StatelessWidget {
  final VoidCallback onPickImage;

  const AppLogoEditor({super.key, required this.onPickImage});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPickImage,
      icon: const Icon(Icons.camera_alt_rounded),
      label: const Text("Change Logo"),
    );
  }
}
