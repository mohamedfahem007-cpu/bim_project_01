import 'package:translator/translator.dart';

/// 🌍 خدمة ترجمة موحدة (Singleton)
class GoogleTranslationService {
  // ✅ إنشاء المثيل الوحيد
  static final GoogleTranslationService _instance =
      GoogleTranslationService._internal();

  // ✅ مُنشئ خاص
  GoogleTranslationService._internal();

  // ✅ الوصول إلى نفس المثيل في أي مكان
  factory GoogleTranslationService() => _instance;

  final GoogleTranslator _translator = GoogleTranslator();

  /// 🧠 كاش لحفظ الترجمات لتقليل الطلبات المتكررة
  final Map<String, String> _cache = {};

  /// 🔁 ترجمة النص مع دعم اكتشاف اللغة التلقائي
  Future<String> translateText(
    String text,
    String targetLang, {
    bool autoDetect = true,
  }) async {
    final cacheKey = '${text}_$targetLang';

    // ✅ إذا كانت الترجمة موجودة بالفعل
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    try {
      final translation = await _translator.translate(
        text,
        from: autoDetect ? 'auto' : 'en',
        to: targetLang,
      );

      // 💾 حفظ الترجمة في الكاش
      _cache[cacheKey] = translation.text;
      return translation.text;
    } catch (e) {
      return text; // في حالة فشل الترجمة
    }
  }

  /// 🧹 تنظيف الكاش (مثلاً عند تغيير اللغة)
  void clearCache() => _cache.clear();
}
