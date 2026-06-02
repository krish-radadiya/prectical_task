import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prectical_task/models/user_model.dart';
import 'package:prectical_task/routes/app_routes.dart';
import 'package:prectical_task/services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  // Login variables
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();
  final isLoginPasswordVisible = false.obs;

  // Signup variables
  final signupNameController = TextEditingController();
  final signupEmailController = TextEditingController();
  final signupMobileController = TextEditingController();
  final signupPasswordController = TextEditingController();
  final signupConfirmPasswordController = TextEditingController();
  final signupFormKey = GlobalKey<FormState>();
  
  final isSignupPasswordVisible = false.obs;
  final isSignupConfirmPasswordVisible = false.obs;
  
  final profileImagePath = RxnString();
  final ImagePicker _picker = ImagePicker();

  void toggleLoginPasswordVisibility() {
    isLoginPasswordVisible.value = !isLoginPasswordVisible.value;
  }

  void toggleSignupPasswordVisibility() {
    isSignupPasswordVisible.value = !isSignupPasswordVisible.value;
  }

  void toggleSignupConfirmPasswordVisibility() {
    isSignupConfirmPasswordVisible.value = !isSignupConfirmPasswordVisible.value;
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        profileImagePath.value = image.path;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
          borderRadius: 16);
    }
  }

  void showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 16.0),
                child: Text('Select Profile Picture', 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.camera_alt, color: Theme.of(context).colorScheme.primary),
                ),
                title: const Text('Take a photo', style: TextStyle(fontWeight: FontWeight.w500)),
                onTap: () {
                  Get.back();
                  pickImage(ImageSource.camera);
                },
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.photo_library, color: Theme.of(context).colorScheme.secondary),
                ),
                title: const Text('Choose from gallery', style: TextStyle(fontWeight: FontWeight.w500)),
                onTap: () {
                  Get.back();
                  pickImage(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> login() async {
    print("--- LOGIN ATTEMPT ---");
    if (!loginFormKey.currentState!.validate()) {
      print("Validation Failed: Form contains errors.");
      return;
    }

    final email = loginEmailController.text.trim();
    final password = loginPasswordController.text;

    print("Attempting to login with Email: $email");

    final user = await _authService.login(email, password);
    if (user != null) {
      print("Login Successful! User Details: ${user.toJson()}");
      Get.snackbar(
        'Welcome Back!', 
        'Logged in successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );
      Get.offAllNamed(AppRoutes.HOME);
    } else {
      print("Login Failed: Invalid credentials.");
      Get.snackbar(
        'Login Failed', 
        'Invalid email or password. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
    }
  }

  Future<void> signup() async {
    print("--- SIGNUP ATTEMPT ---");
    if (!signupFormKey.currentState!.validate()) {
      print("Validation Failed: Form contains errors.");
      return;
    }
    
    if (profileImagePath.value == null) {
      print("Validation Failed: Profile Image is missing.");
      Get.snackbar(
        'Profile Picture Required', 
        'Please select a profile image to continue.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade600,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
        icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
      );
      return;
    }

    final email = signupEmailController.text.trim();
    print("Validating if email already exists: $email");
    
    // Check if email already exists
    final exists = await _authService.checkEmailExists(email);
    if (exists) {
      print("Signup Failed: Email $email already registered.");
      Get.snackbar(
        'Account Exists', 
        'This email is already registered. Please login.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
      return;
    }

    final user = UserModel(
      name: signupNameController.text.trim(),
      email: email,
      mobileNumber: signupMobileController.text.trim(),
      password: signupPasswordController.text,
      profileImagePath: profileImagePath.value,
    );

    print("Saving new user details: ${user.toJson()}");
    await _authService.saveUser(user, loginAfterSave: false);
    
    print("Signup Successful for $email!");
    Get.snackbar(
      'Account Created!', 
      'Please login with your new credentials.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );
    
    // Navigate to Login instead of Home
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
