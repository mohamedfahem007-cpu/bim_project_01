import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileJobsSection extends StatelessWidget {
  final List<Map<String, dynamic>> jobs;
  final VoidCallback onViewAll;

  const ProfileJobsSection({
    super.key,
    required this.jobs,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (jobs.isEmpty) {
      return Text("no_jobs".tr);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "jobs".tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: onViewAll, child: Text("view_all".tr)),
          ],
        ),
        const SizedBox(height: 6),
        ...jobs.take(3).map((job) => _jobTile(job)).toList(),
      ],
    );
  }

  Widget _jobTile(Map<String, dynamic> job) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(job["title"] ?? ""),
      subtitle: Text(job["salary"] ?? ""),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
