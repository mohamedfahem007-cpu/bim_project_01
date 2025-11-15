import 'package:flutter/material.dart';

class AppScrollWrapper extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AppScrollWrapper({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: padding,
      child: child,
    );
  }
}
