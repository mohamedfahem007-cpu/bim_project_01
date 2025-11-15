import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfileQRView extends StatelessWidget {
  final String userId;

  const ProfileQRView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final qrData = "https://businessinmap.com/user/$userId";

    return Scaffold(
      appBar: AppBar(title: Text("qr_title".tr)),
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.7, end: 1.0),
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.scale(scale: value, child: child),
            );
          },
          child: Card(
            elevation: 8,
            shadowColor: Colors.blue.withOpacity(0.3),
            surfaceTintColor: Theme.of(context).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Watermark
                  Text(
                    "BIM - $userId",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),

                  const SizedBox(height: 12),

                  // QR CODE
                  QrImageView(
                    data: qrData,
                    size: 240,
                    version: QrVersions.auto,
                    backgroundColor: Colors.white,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download),
                    label: Text("download_qr".tr),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
