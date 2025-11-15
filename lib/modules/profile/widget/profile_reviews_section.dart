import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileReviewsSection extends StatelessWidget {
  final double rating; // average 0..5
  final int reviewsCount;
  final List<Map<String, dynamic>> recentReviews; // [{name, text, rate}]

  const ProfileReviewsSection({
    super.key,
    required this.rating,
    required this.reviewsCount,
    required this.recentReviews,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(context),
        const SizedBox(height: 8),
        ...recentReviews.map((r) => _reviewTile(r)).toList(),
        if (recentReviews.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text("no_reviews".tr),
          ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            const SizedBox(width: 6),
            Text(
              rating.toStringAsFixed(1),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 6),
            Text("($reviewsCount)"),
          ],
        ),
        TextButton(
          onPressed: () => null, // TODO: navigate to all reviews
          child: Text("all_reviews".tr),
        ),
      ],
    );
  }

  Widget _reviewTile(Map<String, dynamic> r) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: CircleAvatar(
        child: Text(r['name']?.toString().substring(0, 1) ?? "?"),
      ),
      title: Text(r['name'] ?? ""),
      subtitle: Text(r['text'] ?? ""),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, size: 16, color: Colors.amber),
          const SizedBox(width: 4),
          Text((r['rate'] ?? 0).toString()),
        ],
      ),
    );
  }
}
