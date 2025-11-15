import 'package:flutter/material.dart';

class AppFAB extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;
  final double size;

  const AppFAB({
    super.key,
    required this.icon,
    this.onTap,
    this.color,
    this.size = 28,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      onPressed: onTap,
      backgroundColor: color ?? theme.primary,
      elevation: 6,
      shape: const CircleBorder(),
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}
