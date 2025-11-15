import 'package:flutter/material.dart';

class AppCoverEditor extends StatelessWidget {
  final VoidCallback onPickImage;

  const AppCoverEditor({super.key, required this.onPickImage});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton.icon(
          onPressed: onPickImage,
          icon: const Icon(Icons.upload_rounded),
          label: const Text("Change Cover"),
        ),
      ],
    );
  }
}
