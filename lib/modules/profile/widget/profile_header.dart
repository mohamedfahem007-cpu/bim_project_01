import 'dart:io';
import 'package:flutter/material.dart';
import 'app_cover_picker.dart';
import 'app_logo_picker.dart';

class ProfileHeader extends StatelessWidget {
  final String? coverUrl;
  final String? logoUrl;
  final String name;
  final String category;
  final String profileCode;

  final Function(File file) onChangeCover;
  final Function(File file) onChangeLogo;
  final VoidCallback onDownloadQR;

  const ProfileHeader({
    super.key,
    required this.coverUrl,
    required this.logoUrl,
    required this.name,
    required this.category,
    required this.profileCode,
    required this.onChangeCover,
    required this.onChangeLogo,
    required this.onDownloadQR,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppCoverPicker(imageUrl: coverUrl, onPicked: onChangeCover),
        const SizedBox(height: 20),

        AppLogoPicker(imageUrl: logoUrl, onPicked: onChangeLogo),

        const SizedBox(height: 12),

        Text(
          name,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(category, style: const TextStyle(color: Colors.grey)),

        const SizedBox(height: 14),

        GestureDetector(
          onTap: onDownloadQR,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Theme.of(context).colorScheme.primary.withOpacity(.1),
            ),
            child: Text(
              "QR : $profileCode",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
