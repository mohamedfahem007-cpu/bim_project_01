import 'package:bim/modules/auth/login/login_wiew.dart';
import 'package:bim/modules/profile/bindings/profile_binding.dart';
import 'package:get/get.dart';

/// 1️⃣ IMPORT ALL MODULES

import '../modules/auth/auth_binding.dart';

import '../modules/profile/profile_view.dart';

/// 2️⃣ DEFINE ROUTE NAMES
class AppRoutes {
  static const String splash = "/splash";
  static const String login = "/login";
  static const String home = "/home";
  static const String profile = "/profile";
}

/// 3️⃣ DEFINE ALL PAGES WITH BINDINGS
class AppPages {
  static final pages = <GetPage>[
    /// SPLASH
    // GetPage(
    //   name: AppRoutes.splash,
    //   page: () => const SplashView(),
    //   binding: SplashBinding(),
    // ),

    /// LOGIN
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: AuthBinding(),
    ),

    /// HOME
    // GetPage(
    //   name: AppRoutes.home,
    //   page: () => const HomeView(),
    //   binding: HomeBinding(),
    // ),

    /// PROFILE
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(userId: ''),
      binding: ProfileBinding(),
    ),
  ];
}
