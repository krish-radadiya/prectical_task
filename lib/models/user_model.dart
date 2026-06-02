import 'dart:convert';

class UserModel {
  final String name;
  final String email;
  final String mobileNumber;
  final String password;
  final String? profileImagePath;

  UserModel({
    required this.name,
    required this.email,
    required this.mobileNumber,
    required this.password,
    this.profileImagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'mobileNumber': mobileNumber,
      'password': password,
      'profileImagePath': profileImagePath,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      mobileNumber: map['mobileNumber'] ?? '',
      password: map['password'] ?? '',
      profileImagePath: map['profileImagePath'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromMap(json.decode(source));
}
