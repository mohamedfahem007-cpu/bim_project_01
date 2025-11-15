import 'dart:ui';
import 'package:flutter/material.dart';

class AppBlurOverlay extends StatelessWidget {
  final Widget child;
  final bool enabled;
  final double blur;
  final double opacity;
  final Duration duration;
  final Color? tintColor;

  const AppBlurOverlay({
    super.key,
    required this.child,
    this.enabled = true,
    this.blur = 18,
    this.opacity = 0.22,
    this.duration = const Duration(milliseconds: 240),
    this.tintColor,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    final theme = Theme.of(context);
    final color =
        tintColor ??
        (theme.brightness == Brightness.dark
            ? Colors.black.withOpacity(opacity)
            : Colors.white.withOpacity(opacity));

    return Stack(
      children: [
        child,
        AnimatedOpacity(
          opacity: enabled ? 1 : 0,
          duration: duration,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: Container(color: color),
          ),
        ),
      ],
    );
  }
}
