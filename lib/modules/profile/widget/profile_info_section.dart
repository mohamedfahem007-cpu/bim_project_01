import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileInfoSection extends StatelessWidget {
  final String name;
  final String category;
  final String subCategory;
  final String country;
  final String city;
  final String about;
  final int followers;

  const ProfileInfoSection({
    super.key,
    required this.name,
    required this.category,
    required this.subCategory,
    required this.country,
    required this.city,
    required this.about,
    required this.followers,
  });

  @override
  Widget build(BuildContext context) {
    final textStyleTitle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: Theme.of(context).colorScheme.primary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text("$category • $subCategory"),
        const SizedBox(height: 6),
        Text("$country - $city"),
        const SizedBox(height: 10),
        Text("about".tr, style: textStyleTitle),
        Text(about, maxLines: 5),
        const SizedBox(height: 12),
        Text("${'followers'.tr}: $followers"),
      ],
    );
  }
}
