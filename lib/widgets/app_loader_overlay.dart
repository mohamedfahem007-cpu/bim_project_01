import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// الحالة الممكنة للـ Overlay
enum OverlayStateType { idle, loading, success, error, warning }

/// Controller مركزي لإدارة العرض
class AppOverlayController extends GetxController {
  static AppOverlayController get to => Get.find();

  final state = OverlayStateType.idle.obs;
  final message = RxnString();
  final Color? customColor = null;

  Duration autoHideDuration = const Duration(milliseconds: 1400);

  void showLoading({String? msg}) {
    message.value = msg;
    state.value = OverlayStateType.loading;
  }

  void showSuccess({String? msg, Duration? hideAfter}) {
    message.value = msg;
    state.value = OverlayStateType.success;
    _autoHide(hideAfter);
  }

  void showError({String? msg, Duration? hideAfter}) {
    message.value = msg;
    state.value = OverlayStateType.error;
    _autoHide(hideAfter);
  }

  void showWarning({String? msg, Duration? hideAfter}) {
    message.value = msg;
    state.value = OverlayStateType.warning;
    _autoHide(hideAfter);
  }

  void hide() {
    state.value = OverlayStateType.idle;
    message.value = null;
  }

  void _autoHide(Duration? after) {
    final d = after ?? autoHideDuration;
    Future.delayed(d, () {
      if (state.value != OverlayStateType.loading) hide();
    });
  }
}

/// Widget الرئيسي — يجب أن يحيط به محتوى الصفحة (Stack)
class AppLoaderOverlay extends StatelessWidget {
  final Widget child;
  final double blurSigma;
  final Color dimColor;
  final bool blockTouch; // يمنع اللمس خلفه عندما يكون ظاهرًا

  const AppLoaderOverlay({
    super.key,
    required this.child,
    this.blurSigma = 6.0,
    this.dimColor = const Color(0x99000000),
    this.blockTouch = true,
  });

  Color _colorForState(BuildContext context, OverlayStateType s) {
    final theme = Theme.of(context);
    switch (s) {
      case OverlayStateType.success:
        return Colors.green.shade600;
      case OverlayStateType.error:
        return Colors.red.shade600;
      case OverlayStateType.warning:
        return Colors.orange.shade700;
      case OverlayStateType.loading:
      default:
        return theme.colorScheme.primary;
    }
  }

  IconData _iconForState(OverlayStateType s) {
    switch (s) {
      case OverlayStateType.success:
        return Icons.check_circle_outline;
      case OverlayStateType.error:
        return Icons.error_outline;
      case OverlayStateType.warning:
        return Icons.warning_amber_outlined;
      case OverlayStateType.loading:
      default:
        return Icons.autorenew; // used with rotation
    }
  }

  @override
  Widget build(BuildContext context) {
    // controller يجب تثبيته مرة واحدة في main: Get.put(AppOverlayController());
    return Stack(
      children: [
        child,

        // المراقب لحالة الكنترولر
        Obx(() {
          final ctrl = AppOverlayController.to;
          final s = ctrl.state.value;
          final isVisible = s != OverlayStateType.idle;

          if (!isVisible) return const SizedBox.shrink();

          final color = _colorForState(context, s);
          final icon = _iconForState(s);
          final msg = ctrl.message.value;

          return Positioned.fill(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 260),
              opacity: 1,
              child: Stack(
                children: [
                  // منع اللمس خلف اللوير إن لزم
                  if (blockTouch)
                    Positioned.fill(
                      child: ModalBarrier(
                        dismissible: false,
                        color: Colors.black.withOpacity(0.18),
                      ),
                    ),

                  // Blur + Dim
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: blurSigma,
                        sigmaY: blurSigma,
                      ),
                      child: Container(color: dimColor.withOpacity(0.45)),
                    ),
                  ),

                  // مركز اللوحة
                  Center(
                    child: _OverlayCard(
                      color: color,
                      icon: icon,
                      state: s,
                      message: msg,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

/// الكارد الداخلي مع أنيميشن دخول/خروج
class _OverlayCard extends StatefulWidget {
  final Color color;
  final IconData icon;
  final OverlayStateType state;
  final String? message;

  const _OverlayCard({
    required this.color,
    required this.icon,
    required this.state,
    this.message,
  });

  @override
  State<_OverlayCard> createState() => _OverlayCardState();
}

class _OverlayCardState extends State<_OverlayCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _scale = CurvedAnimation(parent: _anim, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _anim, curve: Curves.easeIn);

    _anim.forward();
  }

  @override
  void didUpdateWidget(covariant _OverlayCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _anim.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = widget.state == OverlayStateType.loading;
    final theme = Theme.of(context);

    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          constraints: const BoxConstraints(minWidth: 140, maxWidth: 320),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withOpacity(0.98),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.18),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // أيقونة أو لودر دوار
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withOpacity(0.12),
                ),
                child: Center(
                  child: isLoading
                      ? _RotatingProgress(color: widget.color)
                      : Icon(widget.icon, color: widget.color, size: 28),
                ),
              ),

              const SizedBox(width: 14),

              // نص الرسالة
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.message != null && widget.message!.isNotEmpty)
                      Text(
                        widget.message!,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (widget.message == null || widget.message!.isEmpty)
                      Text(
                        _defaultTextForState(widget.state),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    const SizedBox(height: 4),
                    // وصف صغير
                    Text(
                      _subTextForState(widget.state),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withOpacity(
                          0.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _defaultTextForState(OverlayStateType s) {
    switch (s) {
      case OverlayStateType.loading:
        return "Loading...";
      case OverlayStateType.success:
        return "Success";
      case OverlayStateType.error:
        return "Error";
      case OverlayStateType.warning:
        return "Warning";
      default:
        return "";
    }
  }

  String _subTextForState(OverlayStateType s) {
    switch (s) {
      case OverlayStateType.loading:
        return "Please wait";
      case OverlayStateType.success:
        return "Operation completed";
      case OverlayStateType.error:
        return "Something went wrong";
      case OverlayStateType.warning:
        return "Warning";
      default:
        return "";
    }
  }
}

/// لودر دوار مخصص (تدوير ناعم)
class _RotatingProgress extends StatefulWidget {
  final Color color;
  const _RotatingProgress({required this.color});

  @override
  State<_RotatingProgress> createState() => _RotatingProgressState();
}

class _RotatingProgressState extends State<_RotatingProgress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _c,
      child: Icon(Icons.sync, color: widget.color, size: 22),
    );
  }
}
