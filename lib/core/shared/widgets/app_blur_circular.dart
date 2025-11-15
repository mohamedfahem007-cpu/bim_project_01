import 'package:flutter/material.dart';

class AppCircularBlur extends StatelessWidget {
  final double radius;
  final Offset center;
  final double blurStrength;
  final Widget child;

  const AppCircularBlur({
    super.key,
    required this.child,
    this.radius = 150,
    this.center = const Offset(0, 0),
    this.blurStrength = 25,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: CustomPaint(
            painter: _CircularBlurPainter(
              radius: radius,
              center: center,
              blur: blurStrength,
            ),
          ),
        ),
      ],
    );
  }
}

class _CircularBlurPainter extends CustomPainter {
  final double radius;
  final Offset center;
  final double blur;

  _CircularBlurPainter({
    required this.radius,
    required this.center,
    required this.blur,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    canvas.saveLayer(rect, Paint());

    final circlePaint = Paint()
      ..blendMode = BlendMode.srcOut
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);

    canvas.drawCircle(center, radius, circlePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_) => true;
}
