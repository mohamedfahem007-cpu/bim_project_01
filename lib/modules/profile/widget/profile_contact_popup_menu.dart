import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileContactPopupMenu extends StatelessWidget {
  final VoidCallback onCall;
  final VoidCallback onWhatsapp;
  final VoidCallback onLocation;
  final VoidCallback onCopyLink;

  const ProfileContactPopupMenu({
    super.key,
    required this.onCall,
    required this.onWhatsapp,
    required this.onLocation,
    required this.onCopyLink,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, color: Theme.of(context).colorScheme.primary),
      onSelected: (value) {
        switch (value) {
          case "call":
            onCall();
            break;
          case "whatsapp":
            onWhatsapp();
            break;
          case "location":
            onLocation();
            break;
          case "copy":
            onCopyLink();
            break;
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: "call", child: Text("call".tr)),
        PopupMenuItem(value: "whatsapp", child: Text("whatsapp".tr)),
        PopupMenuItem(value: "location", child: Text("location".tr)),
        PopupMenuItem(value: "copy", child: Text("copy_link".tr)),
      ],
    );
  }
}
