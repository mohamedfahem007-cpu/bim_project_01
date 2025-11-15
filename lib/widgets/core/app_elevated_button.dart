import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool expand;
  final Color? color;
  final Color? textColor;
  final IconData? icon;

  const AppElevatedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.expand = true,
    this.color,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = color ?? Theme.of(context).colorScheme.primary;
    final foregroundColor = textColor ?? Colors.white;

    final childContent = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          ),
        if (isLoading) const SizedBox(width: 10),

        if (!isLoading && icon != null) ...[
          Icon(icon, color: foregroundColor, size: 20),
          const SizedBox(width: 8),
        ],

        if (!isLoading)
          Text(
            text,
            style: TextStyle(
              color: foregroundColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );

    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: foregroundColor,
        minimumSize: const Size(0, 48),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: childContent,
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}
