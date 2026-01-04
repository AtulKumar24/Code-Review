import 'dart:io';

import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/services/storage/securestorage.dart';
import 'package:codereview/core/services/storage/usercache.dart';
import 'package:codereview/data/mappers/usermapper.dart';
import 'package:codereview/data/models/userprofile.dart';
import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/domain/entities/userentity.dart';

class AuthRepositoryImp implements AuthRepository{
  final AuthService authService;
  final UserCache userCache;

  AuthRepositoryImp(this.authService , this.userCache);

  @override
  Future<UserEntity> logIn({
    required String email,
    required String password,
  }) async{
    final UserProfile model = await authService.logIn(email: email, password: password);

    return UserMapper.toEntity(model);
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String pass,
    File? photo,
  })async {
    return authService.signUp(
      name: name,
      email: email,
      pass: pass,
      photo: photo,
    );
  }

  @override
  Future<UserEntity> getProfile() async {
    final token = await SecureStorage().getAccessToken();
    if (token == null) {
      await userCache.clearUser();
      throw Exception("Session Expired");
    }
    try {
      // ALWAYS verify with backend
      final model = await authService.getProfile();
      final user = UserMapper.toEntity(model);

      // Update cache only after success
      await userCache.saveUser(user);
      return user;
    } catch (e) {
      // ❗ CRITICAL: clear stale cache
      await userCache.clearUser();
      rethrow;
    }
  }

  @override
  Future<void> logout() async{
    try {
      await authService.logout();
    } catch (_) {
      // ignore network errors
    } finally {
      await userCache.clearUser();
      await SecureStorage().clearAll();
    }
  }

  @override
  Future<bool> isLoggedIn() async{
    final bool loggedIn = await authService.isLoggedIn();
    return loggedIn;
  }
}