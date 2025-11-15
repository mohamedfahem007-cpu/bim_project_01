import 'dart:ui';
import 'package:flutter/material.dart';

class AppDirectionalBlur extends StatelessWidget {
  final Widget child;
  final double blur;
  final Alignment blurAlignment;
  final double blurHeight;

  const AppDirectionalBlur({
    super.key,
    required this.child,
    this.blur = 20,
    this.blurAlignment = Alignment.topCenter,
    this.blurHeight = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,

        Align(
          alignment: blurAlignment,
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: Container(
                height: blurHeight,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.black.withOpacity(0.15)
                    : Colors.white.withOpacity(0.15),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
