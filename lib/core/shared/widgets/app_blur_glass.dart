import 'dart:ui';
import 'package:flutter/material.dart';

class AppGlassBlur extends StatelessWidget {
  final double blur;
  final double opacity;
  final Widget child;
  final BorderRadius? borderRadius;

  const AppGlassBlur({
    super.key,
    required this.child,
    this.blur = 25,
    this.opacity = 0.15,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white.withOpacity(opacity)
                : Colors.black.withOpacity(opacity),
            borderRadius: borderRadius ?? BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.4), width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}
