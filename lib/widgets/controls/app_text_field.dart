import 'package:flutter/material.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final bool isPassword;
  final bool readOnly;
  final bool enabled;
  final int? maxLength;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final Color? borderColor;
  final Color? errorBorderColor;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.isPassword = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLength,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.borderColor,
    this.errorBorderColor,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool obscure = true;
  String? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderClr = widget.borderColor ?? theme.colorScheme.primary;
    final errorClr = widget.errorBorderColor ?? theme.colorScheme.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(widget.label, style: theme.textTheme.titleMedium),
        const SizedBox(height: 6),

        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && obscure,
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          maxLength: widget.maxLength,
          keyboardType: widget.keyboardType,
          onChanged: (value) {
            setState(() {
              error = widget.validator?.call(value);
            });

            if (widget.onChanged != null) {
              widget.onChanged!(value);
            }
          },
          decoration: InputDecoration(
            counterText: "",
            hintText: widget.hint,
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      obscure ? Icons.visibility_off : Icons.visibility,
                      color: borderClr,
                    ),
                    onPressed: () => setState(() {
                      obscure = !obscure;
                    }),
                  )
                : widget.suffixIcon,
            filled: true,
            fillColor: theme.colorScheme.surface.withOpacity(0.1),

            // Borders
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: borderClr.withOpacity(0.5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: borderClr, width: 1.8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: errorClr, width: 1.6),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: errorClr, width: 1.6),
            ),
          ),
        ),

        // Error message
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              error!,
              style: TextStyle(
                fontSize: 12,
                color: errorClr,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
