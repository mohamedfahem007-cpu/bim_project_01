import 'package:flutter/material.dart';

enum AppSnackbarType { success, error, warning }

class AppSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    AppSnackbarType type = AppSnackbarType.success,
    Duration duration = const Duration(seconds: 2),
  }) {
    final theme = Theme.of(context).colorScheme;

    Color bg;
    IconData icon;

    switch (type) {
      case AppSnackbarType.success:
        bg = theme.primary;
        icon = Icons.check_circle_rounded;
        break;
      case AppSnackbarType.error:
        bg = theme.error;
        icon = Icons.error_rounded;
        break;
      case AppSnackbarType.warning:
        bg = Colors.orange;
        icon = Icons.warning_amber_rounded;
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: duration,
        backgroundColor: bg,
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
