import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileSocialLinks extends StatelessWidget {
  final Map<String, dynamic> links;

  const ProfileSocialLinks({super.key, required this.links});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {"key": "facebook", "icon": Icons.facebook, "color": Colors.blue},
      {"key": "instagram", "icon": Icons.camera_alt, "color": Colors.purple},
      {"key": "tiktok", "icon": Icons.music_note, "color": Colors.black},
      {"key": "youtube", "icon": Icons.play_circle_fill, "color": Colors.red},
      {"key": "website", "icon": Icons.language, "color": Colors.teal},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "social_links".tr,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),

        ...items.map((item) {
          final link = links[item["key"]];
          final visible = links["${item["key"]}_visible"] ?? true;

          if (link == null || link == "" || !visible)
            return const SizedBox.shrink();

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Icon(item["icon"], color: item["color"]),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(link, style: const TextStyle(fontSize: 15)),
                ),
                Icon(
                  Icons.open_in_new,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
