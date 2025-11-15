import 'package:flutter/material.dart';

class ProfileGalleryGrid extends StatelessWidget {
  final List<String> images;
  final List<bool> isCameraImage;

  const ProfileGalleryGrid({
    super.key,
    required this.images,
    required this.isCameraImage,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: images.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
      ),
      itemBuilder: (context, i) {
        return Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(images[i], fit: BoxFit.cover),
              ),
            ),

            /// Camera Icon Overlay
            if (isCameraImage[i])
              const Positioned(
                right: 4,
                top: 4,
                child: Icon(Icons.camera_alt, size: 18, color: Colors.white),
              ),
          ],
        );
      },
    );
  }
}
