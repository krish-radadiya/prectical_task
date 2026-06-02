import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prectical_task/routes/app_pages.dart';
import 'package:prectical_task/routes/app_routes.dart';
import 'package:prectical_task/services/auth_service.dart';
import 'package:prectical_task/utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => AuthService().init());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Practical Task',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.SPLASH,
      getPages: AppPages.pages,
    );
  }
}
