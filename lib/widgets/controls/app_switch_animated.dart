import 'package:flutter/material.dart';

class AppSwitchAnimated extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  const AppSwitchAnimated({
    Key? key,
    required this.value,
    required this.onChanged,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, anim) =>
              ScaleTransition(scale: anim, child: child),
          child: Switch(
            key: ValueKey(value),
            value: value,
            onChanged: onChanged,
            activeThumbColor: primary,
            inactiveThumbColor: Colors.grey.shade400,
          ),
        ),
      ],
    );
  }
}
