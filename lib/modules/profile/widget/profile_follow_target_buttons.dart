import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileFollowTargetButtons extends StatelessWidget {
  final bool isFollowing;
  final bool isTargeting;
  final VoidCallback onFollow;
  final VoidCallback onTarget;

  const ProfileFollowTargetButtons({
    super.key,
    required this.isFollowing,
    required this.isTargeting,
    required this.onFollow,
    required this.onTarget,
  });

  @override
  Widget build(BuildContext context) {
    Color main = Theme.of(context).colorScheme.primary;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onFollow,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: main, width: 1.4),
            ),
            child: Text(isFollowing ? "following".tr : "follow".tr),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: onTarget,
            style: ElevatedButton.styleFrom(backgroundColor: main),
            child: Text(isTargeting ? "targeting".tr : "target".tr),
          ),
        ),
      ],
    );
  }
}
