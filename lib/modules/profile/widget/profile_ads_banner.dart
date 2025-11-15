import 'package:flutter/material.dart';

class ProfileAdsBanner extends StatelessWidget {
  final String? imageUrl;
  final VoidCallback? onTap;

  const ProfileAdsBanner({super.key, this.imageUrl, this.onTap});

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Image.network(
          imageUrl!,
          fit: BoxFit.cover,
          height: 120,
          width: double.infinity,
        ),
      ),
    );
  }
}
