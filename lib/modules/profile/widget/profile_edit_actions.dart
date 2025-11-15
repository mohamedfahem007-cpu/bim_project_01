import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileEditActions extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onShare;
  final VoidCallback onMore;

  const ProfileEditActions({
    super.key,
    required this.onEdit,
    required this.onShare,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        OutlinedButton.icon(
          onPressed: onShare,
          icon: const Icon(Icons.share),
          label: Text("share".tr),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: primary),
          onPressed: onEdit,
          icon: const Icon(Icons.edit),
          label: Text("edit_profile".tr),
        ),
        const SizedBox(width: 8),
        IconButton(onPressed: onMore, icon: const Icon(Icons.more_vert)),
      ],
    );
  }
}
