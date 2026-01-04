import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage{
  static const  jwt_Access_token = 'jwt_Access_token';
  static const  jwt_Refresh_token = 'jwt_Refresh_token';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveAccessToken(String token) async{
    await _storage.write(key: jwt_Access_token, value: token);
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(key: jwt_Access_token);
  }

  Future<void> deleteAccessToken() async{
    await _storage.delete(key: jwt_Access_token);
  }
  Future<void> saveRefreshToken(String token) async{
    await _storage.write(key: jwt_Refresh_token, value: token);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: jwt_Refresh_token);
  }

  Future<void> deleteRefreshToken() async{
    await _storage.delete(key: jwt_Refresh_token);
  }

  Future<void> clearAll() async{
    await _storage.deleteAll();
  }
  Future<void> clearTokens() async {
    await deleteAccessToken();
    await deleteRefreshToken();
  }

  Future<bool> hasSession() async {
    return await getAccessToken() != null &&
        await getRefreshToken() != null;
  }

}

