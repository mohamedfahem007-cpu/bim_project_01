import 'package:flutter/material.dart';

class CameraProofBadge extends StatelessWidget {
  final bool visible;
  final double size;

  const CameraProofBadge({super.key, this.visible = true, this.size = 20});

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();

    return Container(
      width: size + 8,
      height: size + 8,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Icon(Icons.photo_camera, color: Colors.white, size: size),
      ),
    );
  }
}
