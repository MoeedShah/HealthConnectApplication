import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_model.dart';

class AuthService {
  static const _usersKey = 'users';
  static const _nameKey = 'name';
  static const _sessionKey = 'session_user';

  // Signup a new user
  static Future<bool> signUp(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList(_usersKey) ?? [];

    for (var userJson in users) {
      final u = UserModel.fromJson(jsonDecode(userJson));
      if (u.username == user.username) return false; // user already exists
    }

    users.add(jsonEncode(user.toJson()));
    await prefs.setStringList(_usersKey, users);
    return true;
  }

  // Login
  static Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList(_usersKey) ?? [];

    for (var userJson in users) {
      final u = UserModel.fromJson(jsonDecode(userJson));
      if (u.username == username && u.password == password) {
        await prefs.setString(_sessionKey, jsonEncode(u.toJson()));
        return true;
      }
    }
    return false;
  }

  // Get current logged-in user
  static Future<UserModel?> getSessionUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_sessionKey);
    if (jsonStr == null) return null;
    return UserModel.fromJson(jsonDecode(jsonStr));
  }

  // Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
