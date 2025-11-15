import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageItem {
  final String code;
  final String name;
  final String assetFlag; // مسار أيقونة العلم أو emoji

  LanguageItem({
    required this.code,
    required this.name,
    required this.assetFlag,
  });
}

class LanguageSelector extends StatelessWidget {
  final List<LanguageItem> languages;
  final void Function(String code)? onChanged;
  final String? selected;

  const LanguageSelector({
    super.key,
    required this.languages,
    this.onChanged,
    this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final current = selected ?? Get.locale?.languageCode ?? 'en';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: languages.map((lang) {
        final isSelected = lang.code == current;
        return ListTile(
          leading: SizedBox(
            width: 36,
            child: Center(child: Text(lang.assetFlag)),
          ),
          title: Text(lang.name),
          trailing: isSelected
              ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
              : null,
          onTap: () {
            // حدّث Locale باستخدام GetX
            Get.updateLocale(Locale(lang.code));
            if (onChanged != null) onChanged!(lang.code);
          },
        );
      }).toList(),
    );
  }
}
