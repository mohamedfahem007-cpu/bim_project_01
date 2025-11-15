import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppPhoneField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const AppPhoneField({
    super.key,
    required this.controller,
    this.label = "Phone",
  });

  String _format(String value) {
    value = value.replaceAll(' ', '');

    if (value.length > 3 && value.length <= 6) {
      return "${value.substring(0, 3)} ${value.substring(3)}";
    } else if (value.length > 6) {
      return "${value.substring(0, 3)} ${value.substring(3, 6)} ${value.substring(6)}";
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLength: 13,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(11),
      ],
      onChanged: (v) {
        final formatted = _format(v);
        controller.value = TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(offset: formatted.length),
        );
      },
      validator: (v) {
        if (v == null || v.replaceAll(' ', '').length != 11) {
          return "Phone must be 11 digits";
        }
        if (!v.startsWith("01")) return "Must start with 01";
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.phone),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
