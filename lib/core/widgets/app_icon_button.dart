import 'package:flutter/material.dart';

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;
  final double size;
  final double radius;
  final EdgeInsets padding;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 22,
    this.radius = 12,
    this.padding = const EdgeInsets.all(10),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(radius),
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: theme.outline.withOpacity(.2)),
        ),
        child: Icon(icon, size: size, color: color ?? theme.primary),
      ),
    );
  }
}
