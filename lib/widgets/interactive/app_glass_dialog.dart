import 'dart:ui';
import 'package:flutter/material.dart';

class AppGlassDialog extends StatefulWidget {
  final String? title;
  final String? message;
  final Widget? content;
  final String? confirmText;
  final VoidCallback? onConfirm;
  final Color? color;
  final IconData? icon;
  final bool dismissible;

  const AppGlassDialog({
    super.key,
    this.title,
    this.message,
    this.content,
    this.confirmText,
    this.onConfirm,
    this.color,
    this.icon,
    this.dismissible = true,
  });

  // ✅ حالات محددة مسبقًا
  factory AppGlassDialog.success(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    return AppGlassDialog(
      title: title ?? 'Success',
      message: message,
      icon: Icons.check_circle_rounded,
      color: const Color(0xFF007AFF),
      onConfirm: onConfirm,
      confirmText: 'OK',
    );
  }

  factory AppGlassDialog.error(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    return AppGlassDialog(
      title: title ?? 'Error',
      message: message,
      icon: Icons.error_rounded,
      color: Colors.redAccent,
      onConfirm: onConfirm,
      confirmText: 'OK',
    );
  }

  factory AppGlassDialog.warning(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    return AppGlassDialog(
      title: title ?? 'Warning',
      message: message,
      icon: Icons.warning_amber_rounded,
      color: Colors.orangeAccent,
      onConfirm: onConfirm,
      confirmText: 'OK',
    );
  }

  @override
  State<AppGlassDialog> createState() => _AppGlassDialogState();
}

class _AppGlassDialogState extends State<AppGlassDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.reverse();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color effectiveColor =
        widget.color ?? Theme.of(context).colorScheme.primary;

    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: effectiveColor.withOpacity(0.3),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null)
                      Icon(widget.icon, size: 52, color: effectiveColor),
                    if (widget.title != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        widget.title!,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: effectiveColor,
                        ),
                      ),
                    ],
                    if (widget.message != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        widget.message!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                    if (widget.content != null) ...[
                      const SizedBox(height: 12),
                      widget.content!,
                    ],
                    if (widget.confirmText != null) ...[
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed:
                            widget.onConfirm ??
                            () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: effectiveColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(widget.confirmText!),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
