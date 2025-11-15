import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileAlbumsGallery extends StatelessWidget {
  final List<String> images;
  final VoidCallback onViewAll;

  const ProfileAlbumsGallery({
    super.key,
    required this.images,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return Text("no_albums".tr);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "albums".tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: onViewAll, child: Text("view_all".tr)),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 95,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  images[i],
                  width: 95,
                  height: 95,
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
