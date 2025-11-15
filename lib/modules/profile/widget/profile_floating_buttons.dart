import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileFloatingButtons extends StatelessWidget {
  final VoidCallback onAddPost;
  final VoidCallback onAddAlbum;

  const ProfileFloatingButtons({
    super.key,
    required this.onAddPost,
    required this.onAddAlbum,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: "add_post".tr,
          onPressed: onAddPost,
          backgroundColor: primary,
          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 12),
        FloatingActionButton(
          heroTag: "add_album",
          onPressed: onAddAlbum,
          backgroundColor: Colors.orange,
          child: const Icon(Icons.photo_library),
        ),
      ],
    );
  }
}
