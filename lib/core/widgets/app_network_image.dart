import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AppNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final double radius;
  final bool isFromCamera;

  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width = 120,
    this.height = 120,
    this.radius = 12,
    this.isFromCamera = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            width: width,
            height: height,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
            errorWidget: (_, __, ___) => Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(radius),
              ),
              child: const Icon(Icons.broken_image, color: Colors.grey),
            ),
          ),
        ),

        /// badge الكاميرا
        if (isFromCamera)
          Positioned(
            right: 6,
            bottom: 6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.photo_camera,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
      ],
    );
  }
}
