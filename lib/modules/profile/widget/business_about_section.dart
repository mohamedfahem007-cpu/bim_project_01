import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

typedef OnAboutSaved = Future<void> Function(String aboutText);

class BusinessAboutSection extends StatefulWidget {
  final String? initialText;
  final OnAboutSaved? onSave;

  const BusinessAboutSection({super.key, this.initialText, this.onSave});

  @override
  State<BusinessAboutSection> createState() => _BusinessAboutSectionState();
}

class _BusinessAboutSectionState extends State<BusinessAboutSection> {
  late TextEditingController _ctrl;
  Timer? _debounce;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _onChanged(String val) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () async {
      setState(() => _saving = true);
      if (widget.onSave != null) await widget.onSave!(val);
      if (mounted) setState(() => _saving = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('about'.tr, style: Get.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextFormField(
          controller: _ctrl,
          maxLines: 6,
          onChanged: _onChanged,
          decoration: InputDecoration(
            hintText: 'about_hint'.tr,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: _saving
                ? const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
