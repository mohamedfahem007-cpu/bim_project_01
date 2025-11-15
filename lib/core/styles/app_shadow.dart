import 'package:flutter/material.dart';

class AppShadow {
  static List<BoxShadow> soft(double value) => [
    BoxShadow(
      color: Colors.black.withOpacity(0.07),
      blurRadius: value,
      offset: const Offset(0, 4),
    ),
  ];
}
