import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileStatsBar extends StatelessWidget {
  final int posts;
  final int albums;
  final double rate;

  const ProfileStatsBar({
    super.key,
    required this.posts,
    required this.albums,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    Widget item(String label, String value) {
      return Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          item("posts".tr, posts.toString()),
          item("albums".tr, albums.toString()),
          item("rating".tr, rate.toStringAsFixed(1)),
        ],
      ),
    );
  }
}
