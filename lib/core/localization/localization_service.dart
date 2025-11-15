import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'bim_translations.dart';

class LocalizationService extends Translations {
  static final _storage = GetStorage();
  static const _languageKey = 'language_code';

  // اللغات المدعومة
  static final locales = {
    'ar': const Locale('ar', 'EG'),
    'en': const Locale('en', 'US'),
    'fr': const Locale('fr', 'FR'),
    'de': const Locale('de', 'DE'),
    'es': const Locale('es', 'ES'),
    'it': const Locale('it', 'IT'),
    'tr': const Locale('tr', 'TR'),
    'ru': const Locale('ru', 'RU'),
  };

  // اللغة الافتراضية
  static const fallbackLocale = Locale('en', 'US');

  /// الحصول على اللغة الحالية من التخزين أو النظام
  static Locale getCurrentLocale() {
    final savedLang = _storage.read(_languageKey);
    if (savedLang != null && locales.containsKey(savedLang)) {
      return locales[savedLang]!;
    }
    return Get.deviceLocale ?? fallbackLocale;
  }

  /// تغيير اللغة وتخزينها
  static void changeLocale(String langCode) {
    final locale = locales[langCode];
    if (locale != null) {
      Get.updateLocale(locale);
      _storage.write(_languageKey, langCode);
    }
  }

  /// مفاتيح الترجمة
  @override
  Map<String, Map<String, String>> get keys => BimTranslations().keys;
}
