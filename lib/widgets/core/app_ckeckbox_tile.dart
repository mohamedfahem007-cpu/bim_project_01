import 'package:flutter/material.dart';

class AppCheckboxTile extends StatelessWidget {
  final bool value;
  final void Function(bool?) onChanged;
  final String text;

  const AppCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}
