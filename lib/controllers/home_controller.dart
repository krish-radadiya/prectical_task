import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prectical_task/routes/app_routes.dart';
import 'package:prectical_task/services/auth_service.dart';
import '../models/user_model.dart';

class HomeController extends GetxController {
  final AuthService authService = Get.find<AuthService>();

  final RxList<UserModel> allUsers = <UserModel>[].obs;
  
  final RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    print("--- HOME SCREEN INITIALIZED ---");
    loadAllUsers();
  }

  void loadAllUsers() {
    print("Loading all users from storage...");
    allUsers.assignAll(authService.getAllUsers());
    print("Loaded ${allUsers.length} users successfully!");
    for (var u in allUsers) {
      print("User found: ${u.name} (${u.email})");
    }
  }

  void changeTabIndex(int index) {
    if (index == 2) {
      Get.toNamed(AppRoutes.PROFILE);
    } else {
      currentIndex.value = index;
    }
  }

  void logout() async {
    await authService.logout();
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  String getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning,';
    } else if (hour < 17) {
      return 'Good Afternoon,';
    } else if (hour < 20) {
      return 'Good Evening,';
    } else {
      return 'Good Night,';
    }
  }

}

