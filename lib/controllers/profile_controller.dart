import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prectical_task/routes/app_routes.dart';
import 'package:prectical_task/services/auth_service.dart';

class ProfileController extends GetxController {
  final AuthService authService = Get.find<AuthService>();

  final TextEditingController nameController = TextEditingController();

  void logout() async {
    await authService.logout();
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  void updateName() async {
    final newName = nameController.text.trim();
    if (newName.isNotEmpty) {
      await authService.updateUserName(newName);
      Get.back(); // close dialog
      Get.snackbar(
        'Success', 
        'Profile updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
