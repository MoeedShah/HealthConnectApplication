// models/user_model.dart
class UserModel {
  // final String name;
  final String username;
  final String password;

  UserModel({/*required this.name,*/ required this.username, required this.password});

  Map<String, dynamic> toJson() => {
    // 'name': name,
    'username': username,
    'password': password,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      // name: json['name'],
      username: json['username'],
      password: json['password'],
    );
  }
}