import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import '../model/profile_model.dart';

class ProfileAboutSection extends StatelessWidget {
  final ProfileModel model;

  const ProfileAboutSection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "about".tr,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(model.about.isEmpty ? "no_info".tr : model.about),
        ],
      ),
    );
  }
}
