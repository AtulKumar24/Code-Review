import 'dart:convert';

import 'package:codereview/domain/entities/userentity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSimplePrefs {
  static SharedPreferences? _preferences;

  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();


  static Future<bool> setString(String key, String value) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.getString(key);
  }

  static Future<bool> setBool(String key, bool value) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.setBool(key, value);
  }

  static Future<bool?> getBool(String key) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.getBool(key);
  }

  static Future<bool> remove(String key) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.remove(key);
  }

  static Future<bool> clear() async {
    final SharedPreferences prefs = _preferences!;
    return prefs.clear();
  }

  static Future<bool> containsKey(String key) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.containsKey(key);
  }

  static Future<bool> setMap(String key, Map<String, dynamic> value) async {
    final SharedPreferences prefs = _preferences!;
    return prefs.setString(key, jsonEncode(value));
  }

  static Future<Map<String, dynamic>?> getMap(String key) async {
    final SharedPreferences prefs = _preferences!;
    final String? value = prefs.getString(key);
    if (value == null) {
      return null;
    }
    return jsonDecode(value);
  }
}
