import 'dart:convert';

import 'package:codereview/domain/entities/userentity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserCache{
  static const _key = 'cached_user';
  static SharedPreferences? _preferences;
  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();

  Future<void> saveUser(UserEntity user) {
    final SharedPreferences prefs = _preferences!;
    return prefs.setString(
      _key,
      jsonEncode({
        'username': user.name,
        'email': user.email,
        'photo': user.photo,
      }),
    );
  }

  Future<UserEntity?> getUser() async {
    final SharedPreferences prefs = _preferences!;
    final String? userJson = prefs.getString(_key);
    if (userJson == null) {
      throw Exception('User not found');
    }
    final Map<String, dynamic> userMap = jsonDecode(userJson);

    return UserEntity(name: userMap['username'], email: userMap['email'], photo: userMap['photo']);
  }

  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}