import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileContactButtons extends StatelessWidget {
  final VoidCallback onCall;
  final VoidCallback onWhatsapp;
  final VoidCallback onLocation;

  const ProfileContactButtons({
    super.key,
    required this.onCall,
    required this.onWhatsapp,
    required this.onLocation,
  });

  @override
  Widget build(BuildContext context) {
    Color main = Theme.of(context).colorScheme.primary;

    Widget btn(IconData icon, String label, VoidCallback onTap, Color color) {
      return Expanded(
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon, color: Colors.white),
          label: Text(label.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      );
    }

    return Row(
      children: [
        btn(Icons.phone, "call", onCall, main),
        const SizedBox(width: 8),
        btn(Icons.whatsapp, "whatsapp", onWhatsapp, Colors.green),
        const SizedBox(width: 8),
        btn(Icons.location_on, "location", onLocation, Colors.redAccent),
      ],
    );
  }
}
