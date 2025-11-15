import 'dart:ui';

import 'package:flutter/material.dart';

class AppBlurController extends StatefulWidget {
  final Widget child;
  final bool enabled;
  final Duration duration;

  const AppBlurController({
    super.key,
    required this.child,
    required this.enabled,
    this.duration = const Duration(milliseconds: 300),
  });

  @override
  State<AppBlurController> createState() => _AppBlurControllerState();
}

class _AppBlurControllerState extends State<AppBlurController>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _blurAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _blurAnimation = Tween<double>(
      begin: 0,
      end: 25,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    if (widget.enabled) _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AppBlurController old) {
    if (widget.enabled != old.enabled) {
      widget.enabled ? _controller.forward() : _controller.reverse();
    }
    super.didUpdateWidget(old);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _blurAnimation,
      builder: (_, __) {
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: _blurAnimation.value,
            sigmaY: _blurAnimation.value,
          ),
          child: widget.child,
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
