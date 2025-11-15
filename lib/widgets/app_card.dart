import 'dart:ui';
import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final double radius;
  final double elevation;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final bool enableBlur;
  final bool enableRipple;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Duration animationDuration;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.radius = 16,
    this.elevation = 0,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 0,
    this.enableBlur = false,
    this.enableRipple = true,
    this.onTap,
    this.onLongPress,
    this.animationDuration = const Duration(milliseconds: 250),
  });

  @override
  Widget build(BuildContext context) {
    final cardColor =
        backgroundColor ??
        Theme.of(context).colorScheme.surface.withOpacity(0.95);

    Widget content = AnimatedContainer(
      duration: animationDuration,
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(16),
      margin: margin,
      decoration: BoxDecoration(
        color: enableBlur ? cardColor.withOpacity(0.45) : cardColor,
        borderRadius: BorderRadius.circular(radius),
        border: borderColor != null && borderWidth > 0
            ? Border.all(color: borderColor!, width: borderWidth)
            : null,
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: elevation,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (enableBlur) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: content,
        ),
      );
    }

    if (enableRipple && (onTap != null || onLongPress != null)) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          onLongPress: onLongPress,
          child: content,
        ),
      );
    }

    return content;
  }
}
