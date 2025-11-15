import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const BIMApp());
}

class BIMApp extends StatelessWidget {
  const BIMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "BIM",
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,

      // سنضيف الترجمة لاحقًا
      locale: const Locale("en"),
      fallbackLocale: const Locale("en"),
    );
  }
}
