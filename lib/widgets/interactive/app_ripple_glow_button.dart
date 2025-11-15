import 'package:flutter/material.dart';

class AppRippleGlowButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final Color? color;

  const AppRippleGlowButton({
    Key? key,
    required this.text,
    required this.onTap,
    this.color,
  }) : super(key: key);

  @override
  State<AppRippleGlowButton> createState() => _AppRippleGlowButtonState();
}

class _AppRippleGlowButtonState extends State<AppRippleGlowButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        Future.delayed(
          const Duration(milliseconds: 150),
          () => setState(() => _isPressed = false),
        );
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: color.withOpacity(_isPressed ? 0.8 : 1),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(_isPressed ? 0.3 : 0.6),
              blurRadius: _isPressed ? 8 : 18,
              spreadRadius: _isPressed ? 1 : 4,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: Center(
          child: Text(
            widget.text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
