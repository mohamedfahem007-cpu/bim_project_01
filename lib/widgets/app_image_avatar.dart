import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AppImagePicker extends StatelessWidget {
  final Function(File file)? onImageSelected;
  final String watermarkText;

  const AppImagePicker({
    super.key,
    required this.onImageSelected,
    this.watermarkText = "BIM",
  });

  Future<File?> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source, imageQuality: 70);

    if (file == null) return null;
    return File(file.path);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildButton(
          icon: Icons.camera_alt_rounded,
          label: "camera",
          onTap: () async {
            final file = await _pick(ImageSource.camera);
            if (file != null) onImageSelected?.call(file);
          },
        ),
        const SizedBox(width: 12),
        _buildButton(
          icon: Icons.photo_library_rounded,
          label: "gallery",
          onTap: () async {
            final file = await _pick(ImageSource.gallery);
            if (file != null) onImageSelected?.call(file);
          },
        ),
      ],
    );
  }

  Widget _buildButton({
    required IconData icon,
    required String label,
    required Function() onTap,
  }) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}
