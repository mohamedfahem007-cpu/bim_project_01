import 'package:flutter/material.dart';

enum SnackbarType { success, error, warning }

class AppSnackbar {
  static void show(BuildContext context, String message, SnackbarType type) {
    Color bgColor;
    switch (type) {
      case SnackbarType.success:
        bgColor = Theme.of(context).colorScheme.primary;
        break;
      case SnackbarType.error:
        bgColor = Colors.red;
        break;
      case SnackbarType.warning:
        bgColor = Colors.orange;
        break;
    }

    final snackBar = SnackBar(
      content: Text(message, style: const TextStyle(color: Colors.white)),
      backgroundColor: bgColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
