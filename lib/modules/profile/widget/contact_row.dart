import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';

class ContactRow extends StatelessWidget {
  final String? phone;
  final String? whatsapp;
  final String? website;

  const ContactRow({super.key, this.phone, this.whatsapp, this.website});

  Future<void> _launch(String uri) async {
    final u = Uri.parse(uri);
    if (await canLaunchUrl(u)) {
      await launchUrl(u, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('error'.tr, 'cannot_open'.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (phone != null && phone!.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.call),
            color: Theme.of(context).colorScheme.primary,
            onPressed: () => _launch('tel:$phone'),
            tooltip: 'call'.tr,
          ),
        if (whatsapp != null && whatsapp!.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.whatsapp),
            color: Colors.green,
            onPressed: () => _launch('https://wa.me/$whatsapp'),
            tooltip: 'whatsapp'.tr,
          ),
        if (website != null && website!.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.public),
            onPressed: () => _launch(website!),
            tooltip: 'website'.tr,
          ),
      ],
    );
  }
}
