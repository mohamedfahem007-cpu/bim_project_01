import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get/get_utils/get_utils.dart';

class GoogleTranslateWidget extends StatefulWidget {
  final String apiKey; // ضع المفتاح هنا أو من config
  final String initialText;
  final String targetLang; // 'ar','en','tr','ru'...
  final ValueChanged<String>? onTranslated;

  const GoogleTranslateWidget({
    super.key,
    required this.apiKey,
    required this.initialText,
    this.targetLang = 'ar',
    this.onTranslated,
  });

  @override
  State<GoogleTranslateWidget> createState() => _GoogleTranslateWidgetState();
}

class _GoogleTranslateWidgetState extends State<GoogleTranslateWidget> {
  bool _loading = false;
  String? _result;
  final Dio _dio = Dio();

  Future<void> _translate() async {
    setState(() => _loading = true);
    try {
      // REST endpoint (Google translate v2). إذا تستخدم v3 أو خدمة أخرى عدّل هنا.
      final url = 'https://translation.googleapis.com/language/translate/v2';
      final resp = await _dio.post(
        url,
        data: {
          'q': widget.initialText,
          'target': widget.targetLang,
          'format': 'text',
          'key': widget.apiKey,
        },
      );
      final translated =
          resp.data?['data']?['translations']?[0]?['translatedText'];
      setState(() => _result = translated?.toString() ?? '');
      if (widget.onTranslated != null) widget.onTranslated!(_result ?? '');
    } catch (e) {
      setState(() => _result = null);
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _translate();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _loading
                    ? 'translating...'.tr
                    : (_result ?? 'translation_failed'.tr),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.refresh_rounded),
              onPressed: _loading ? null : _translate,
            ),
          ],
        ),
      ),
    );
  }
}
