import 'package:flutter/material.dart';

class AppPageWrapper extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;
  final Widget? floating;

  const AppPageWrapper({
    super.key,
    required this.title,
    required this.child,
    this.actions,
    this.floating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      floatingActionButton: floating,
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}
