import 'package:flutter/material.dart';

class AppSectionTitle extends StatelessWidget {
  final String title;
  final EdgeInsets padding;

  const AppSectionTitle({
    super.key,
    required this.title,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
