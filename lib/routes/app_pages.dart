import 'package:get/get.dart';
import 'package:prectical_task/bindings/auth_binding.dart';
import 'package:prectical_task/bindings/home_binding.dart';
import 'package:prectical_task/bindings/profile_binding.dart';
import 'package:prectical_task/bindings/splash_binding.dart';
import 'package:prectical_task/routes/app_routes.dart';
import 'package:prectical_task/views/home_screen.dart';
import 'package:prectical_task/views/login_screen.dart';
import 'package:prectical_task/views/profile_screen.dart';
import 'package:prectical_task/views/signup_screen.dart';
import 'package:prectical_task/views/splash_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => const SignupScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
    ),
  ];
}
