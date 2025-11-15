import 'package:flutter/material.dart';

final Color primaryColor = const Color(0xFF007AFF);

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    brightness: Brightness.light,
  ),
  primaryColor: primaryColor,
  visualDensity: VisualDensity.adaptivePlatformDensity,
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    brightness: Brightness.dark,
  ),
  primaryColor: primaryColor,
  visualDensity: VisualDensity.adaptivePlatformDensity,
);
