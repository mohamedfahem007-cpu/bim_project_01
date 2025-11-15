import 'package:flutter/material.dart';
import '../core/constant/app_colors.dart';

class AppFABGlow extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? glowColor;

  const AppFABGlow({
    super.key,
    this.onPressed,
    this.icon = Icons.add,
    this.glowColor,
  });

  @override
  State<AppFABGlow> createState() => _AppFABGlowState();
}

class _AppFABGlowState extends State<AppFABGlow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: false);

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glowColor = widget.glowColor ?? AppColors.primary;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _GlowPainter(
            progress: _animation.value,
            glowColor: glowColor.withOpacity(0.4),
          ),
          child: child,
        );
      },
      child: FloatingActionButton(
        onPressed: widget.onPressed,
        backgroundColor: AppColors.primary,
        elevation: 6,
        shape: const CircleBorder(),
        child: Icon(widget.icon, color: Colors.white, size: 28),
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  final double progress;
  final Color glowColor;

  _GlowPainter({required this.progress, required this.glowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width * 0.6 + (progress * 15);
    final paint = Paint()
      ..color = glowColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8 - (progress * 6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _GlowPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
