import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileQRCodeButton extends StatelessWidget {
  final VoidCallback onTap;

  const ProfileQRCodeButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return IconButton(
      icon: Icon(Icons.qr_code_2, size: 32, color: color),
      onPressed: onTap,
      tooltip: "qr_code".tr,
    );
  }
}
