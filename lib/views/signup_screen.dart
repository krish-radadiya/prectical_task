import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prectical_task/controllers/auth_controller.dart';
import 'package:prectical_task/utils/app_colors.dart';
import 'package:prectical_task/widgets/custom_button.dart';
import 'package:prectical_task/widgets/custom_text_field.dart';

class SignupScreen extends GetView<AuthController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Get.back(),
        ),
        title: const Text('Create Account'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: controller.signupFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Obx(() => CircleAvatar(
                              radius: 64,
                              backgroundColor: AppColors.surface,
                              backgroundImage: controller.profileImagePath.value != null
                                  ? FileImage(File(controller.profileImagePath.value!))
                                  : null,
                              child: controller.profileImagePath.value == null
                                  ? const Icon(Icons.person_rounded, size: 64, color: AppColors.primaryLight)
                                  : null,
                            )),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () => controller.showImagePickerOptions(context),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                CustomTextField(
                  controller: controller.signupNameController,
                  label: 'Full Name',
                  prefixIcon: Icons.person_rounded,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Please enter your full name';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: controller.signupEmailController,
                  label: 'Email Address',
                  prefixIcon: Icons.email_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Please enter your email';
                    if (!GetUtils.isEmail(value)) return 'Please enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: controller.signupMobileController,
                  label: 'Mobile Number',
                  prefixIcon: Icons.phone_rounded,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Please enter your mobile number';
                    if (!GetUtils.isPhoneNumber(value) || value.length != 10) {
                      return 'Please enter exactly 10 digits';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Obx(() => CustomTextField(
                      controller: controller.signupPasswordController,
                      label: 'Password',
                      prefixIcon: Icons.lock_rounded,
                      obscureText: !controller.isSignupPasswordVisible.value,
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isSignupPasswordVisible.value
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: controller.toggleSignupPasswordVisibility,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter a password';
                        if (value.length < 6) return 'Password must be at least 6 characters';
                        return null;
                      },
                    )),
                const SizedBox(height: 20),
                Obx(() => CustomTextField(
                      controller: controller.signupConfirmPasswordController,
                      label: 'Confirm Password',
                      prefixIcon: Icons.lock_clock_rounded,
                      obscureText: !controller.isSignupConfirmPasswordVisible.value,
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isSignupConfirmPasswordVisible.value
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: controller.toggleSignupConfirmPasswordVisibility,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please confirm your password';
                        if (value != controller.signupPasswordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    )),
                const SizedBox(height: 40),
                CustomButton(
                  text: 'Create Account',
                  onPressed: controller.signup,
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
