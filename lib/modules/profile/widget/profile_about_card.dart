import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileAboutCard extends StatefulWidget {
  final String about;

  const ProfileAboutCard({super.key, required this.about});

  @override
  State<ProfileAboutCard> createState() => _ProfileAboutCardState();
}

class _ProfileAboutCardState extends State<ProfileAboutCard> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          expanded
              ? widget.about
              : widget.about.substring(
                  0,
                  widget.about.length > 100 ? 100 : widget.about.length,
                ),
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 8),
        if (widget.about.length > 100)
          GestureDetector(
            onTap: () => setState(() => expanded = !expanded),
            child: Text(
              expanded ? "show_less".tr : "read_more".tr,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }
}
