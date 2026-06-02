import 'package:get/get.dart';
import 'package:prectical_task/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  late SharedPreferences _prefs;
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  
  Future<AuthService> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadUser();
    return this;
  }

  void _loadUser() {
    final userJson = _prefs.getString('current_user');
    if (userJson != null) {
      currentUser.value = UserModel.fromJson(userJson);
    }
  }

  bool get isLoggedIn => currentUser.value != null;

  Future<void> saveUser(UserModel user, {bool loginAfterSave = true}) async {
    print("AuthService: Saving user ${user.email} to SharedPreferences...");
    List<String> usersList = _prefs.getStringList('users_db') ?? [];
    
    // Check if user already exists
    int existingIndex = usersList.indexWhere((u) {
      final decoded = UserModel.fromJson(u);
      return decoded.email == user.email;
    });

    if (existingIndex >= 0) {
      print("AuthService: User already exists, updating existing record.");
      usersList[existingIndex] = user.toJson();
    } else {
      print("AuthService: New user, adding to database.");
      usersList.add(user.toJson());
    }
    
    await _prefs.setStringList('users_db', usersList);
    print("AuthService: Total registered users in DB: ${usersList.length}");
    
    if (loginAfterSave) {
      print("AuthService: Logging in newly saved user automatically...");
      await _prefs.setString('current_user', user.toJson());
      currentUser.value = user;
    }
  }

  Future<UserModel?> login(String email, String password) async {
    List<String> usersList = _prefs.getStringList('users_db') ?? [];
    
    for (String userStr in usersList) {
      final user = UserModel.fromJson(userStr);
      if (user.email == email && user.password == password) {
        await _prefs.setString('current_user', user.toJson());
        currentUser.value = user;
        return user;
      }
    }
    return null;
  }

  Future<bool> checkEmailExists(String email) async {
    List<String> usersList = _prefs.getStringList('users_db') ?? [];
    for (String userStr in usersList) {
      final user = UserModel.fromJson(userStr);
      if (user.email == email) {
        return true;
      }
    }
    return false;
  }

  List<UserModel> getAllUsers() {
    List<String> usersList = _prefs.getStringList('users_db') ?? [];
    return usersList.map((u) => UserModel.fromJson(u)).toList();
  }

  Future<void> updateUserName(String newName) async {
    if (currentUser.value == null) return;
    
    final updatedUser = UserModel(
      name: newName,
      email: currentUser.value!.email,
      mobileNumber: currentUser.value!.mobileNumber,
      password: currentUser.value!.password,
      profileImagePath: currentUser.value!.profileImagePath,
    );

    // Update in database
    List<String> usersList = _prefs.getStringList('users_db') ?? [];
    int existingIndex = usersList.indexWhere((u) {
      return UserModel.fromJson(u).email == updatedUser.email;
    });

    if (existingIndex >= 0) {
      usersList[existingIndex] = updatedUser.toJson();
      await _prefs.setStringList('users_db', usersList);
    }
    
    // Update current session
    await _prefs.setString('current_user', updatedUser.toJson());
    currentUser.value = updatedUser;
  }

  Future<void> logout() async {
    await _prefs.remove('current_user');
    currentUser.value = null;
  }
}
