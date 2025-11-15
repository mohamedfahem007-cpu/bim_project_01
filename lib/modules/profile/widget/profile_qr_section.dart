import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfileQRCodeSection extends StatelessWidget {
  final String profileLink;
  final String profileCode;
  final VoidCallback onDownload;

  const ProfileQRCodeSection({
    super.key,
    required this.profileLink,
    required this.profileCode,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "profile_code".tr,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(profileCode, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 16),

        /// QR
        QrImageView(
          data: profileLink,
          version: QrVersions.auto,
          size: 160,
          backgroundColor: Colors.white,
        ),

        const SizedBox(height: 12),

        ElevatedButton.icon(
          onPressed: onDownload,
          icon: const Icon(Icons.download),
          label: Text("download_qr".tr),
          style: ElevatedButton.styleFrom(backgroundColor: primary),
        ),
      ],
    );
  }
}
