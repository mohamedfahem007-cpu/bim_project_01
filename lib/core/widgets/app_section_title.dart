import 'package:flutter/material.dart';

class AppSectionTitle extends StatelessWidget {
  final String title;
  final EdgeInsets margin;

  const AppSectionTitle({
    super.key,
    required this.title,
    this.margin = const EdgeInsets.only(bottom: 10),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Container(height: 2, width: 50, color: theme.colorScheme.primary),
        ],
      ),
    );
  }
}
