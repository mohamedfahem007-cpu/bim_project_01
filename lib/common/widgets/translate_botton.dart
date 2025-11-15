import 'package:flutter/material.dart';
import 'package:get/get.dart';

// لاستخدام لغة التطبيق الحالية
import '../../core/services/google_translation_service.dart';

class TranslateButton extends StatefulWidget {
  final String text;
  final Function(String)? onTranslated;

  const TranslateButton({Key? key, required this.text, this.onTranslated})
    : super(key: key);

  @override
  State<TranslateButton> createState() => _TranslateButtonState();
}

class _TranslateButtonState extends State<TranslateButton> {
  bool _loading = false;
  String? _translatedText;
  final _translator = GoogleTranslationService();

  Future<void> _translate() async {
    setState(() => _loading = true);

    // 🔍 تحديد اللغة الحالية من Get.locale
    final targetLang = Get.locale?.languageCode ?? "en";

    final result = await _translator.translateText(widget.text, targetLang);

    setState(() {
      _translatedText = result;
      _loading = false;
    });

    widget.onTranslated?.call(result);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_translatedText != null)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                _translatedText!,
                style: TextStyle(
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _loading ? null : _translate,
            icon: _loading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.translate, size: 18),
            label: Text(
              _loading ? "..." : "translate".tr, // 🔄 النص من ملف الترجمة
              style: const TextStyle(fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }
}
