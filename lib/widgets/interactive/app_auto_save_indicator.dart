import 'package:flutter/material.dart';

class AppAutoSaveIndicator extends StatelessWidget {
  final bool isSaving;
  const AppAutoSaveIndicator({Key? key, required this.isSaving})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: isSaving
          ? Text(
              "Saving...",
              key: const ValueKey("saving"),
              style: TextStyle(color: Colors.grey.shade600),
            )
          : Row(
              key: const ValueKey("saved"),
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.check_circle, color: Colors.green, size: 18),
                SizedBox(width: 6),
                Text("Saved", style: TextStyle(color: Colors.green)),
              ],
            ),
    );
  }
}
