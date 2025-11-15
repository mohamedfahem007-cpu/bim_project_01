import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePostsList extends StatelessWidget {
  final List<Map<String, dynamic>>
  posts; // [{id, title, image, created_at, likes, comments}]

  const ProfilePostsList({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Center(child: Text("no_posts".tr));
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: posts.length,
      separatorBuilder: (_, __) => const Divider(height: 10),
      itemBuilder: (context, i) {
        final p = posts[i];
        return _postTile(context, p);
      },
    );
  }

  Widget _postTile(BuildContext context, Map<String, dynamic> p) {
    return InkWell(
      onTap: () {
        // TODO: open post detail
      },
      child: Row(
        children: [
          if ((p['image'] ?? "").isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                p['image'],
                width: 88,
                height: 64,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(width: 88, height: 64, color: Colors.grey.shade200),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p['title'] ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.favorite, size: 16, color: Colors.redAccent),
                    const SizedBox(width: 6),
                    Text("${p['likes'] ?? 0}"),
                    const SizedBox(width: 12),
                    Icon(Icons.comment, size: 16),
                    const SizedBox(width: 6),
                    Text("${p['comments'] ?? 0}"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
