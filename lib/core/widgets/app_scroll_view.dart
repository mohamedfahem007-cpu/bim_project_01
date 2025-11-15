import 'package:flutter/material.dart';

class AppScrollView extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool safeArea;
  final ScrollPhysics? physics;
  final Axis scrollDirection;
  final bool dismissKeyboard;

  const AppScrollView({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.safeArea = true,
    this.physics,
    this.scrollDirection = Axis.vertical,
    this.dismissKeyboard = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = SingleChildScrollView(
      padding: padding,
      scrollDirection: scrollDirection,
      physics:
          physics ??
          const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      child: child,
    );

    // إغلاق الكيبورد عند السحب
    if (dismissKeyboard) {
      content = GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: content,
      );
    }

    // إضافة SafeArea إذا كانت مفعّلة
    if (safeArea) {
      content = SafeArea(child: content);
    }

    return content;
  }
}
