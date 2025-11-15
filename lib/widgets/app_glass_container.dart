import 'dart:ui';
import 'package:flutter/material.dart';

class AppGlassContainer extends StatelessWidget {
  final Widget child;
  final double blur;
  final double radius;
  final Color? color;

  const AppGlassContainer({
    super.key,
    required this.child,
    this.blur = 18,
    this.radius = 20,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: color ?? theme.colorScheme.surface.withOpacity(0.2),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: child,
        ),
      ),
    );
  }
}
