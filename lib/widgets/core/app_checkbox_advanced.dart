import 'package:flutter/material.dart';

class AppCheckboxAdvanced extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final String? subtitle;
  final bool tristate;
  final double size;
  final bool soundOnTap;

  const AppCheckboxAdvanced({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.subtitle,
    this.tristate = false,
    this.size = 22,
    this.soundOnTap = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color active = theme.colorScheme.primary;
    Color border = theme.colorScheme.outline;

    return InkWell(
      onTap: onChanged == null
          ? null
          : () {
              final next = (value == null && tristate)
                  ? true
                  : (value == true ? false : true);
              if (soundOnTap) {
                // you can add a sound player here
              }
              onChanged?.call(next);
            },
      borderRadius: BorderRadius.circular(6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: value == true ? active : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: value == true ? active : border,
                width: 2,
              ),
            ),
            child: value == true
                ? Icon(
                    Icons.check,
                    size: size * 0.7,
                    color: theme.colorScheme.onPrimary,
                  )
                : (value == null
                      ? Icon(Icons.remove, size: size * 0.7, color: border)
                      : null),
          ),
          if (label != null) ...[
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label!, style: theme.textTheme.bodyMedium),
                if (subtitle != null)
                  Text(subtitle!, style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
