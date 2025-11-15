import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileFollowersCounter extends StatelessWidget {
  final int followers;
  final int following;

  const ProfileFollowersCounter({
    super.key,
    required this.followers,
    required this.following,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    Widget item(String title, int value) {
      return Column(
        children: [
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(title.tr, style: const TextStyle(fontSize: 13)),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        item("followers", followers),
        const SizedBox(width: 30),
        item("following", following),
      ],
    );
  }
}
