import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileMapSection extends StatelessWidget {
  final double? distanceKm;
  final String locationText;

  const ProfileMapSection({
    super.key,
    required this.locationText,
    this.distanceKm,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "location".tr,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(locationText),
        const SizedBox(height: 8),
        if (distanceKm != null)
          Text(
            "${"distance".tr}: ${distanceKm!.toStringAsFixed(1)} km",
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
