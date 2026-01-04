import 'dart:io';
import 'package:codereview/domain/entities/userentity.dart';

abstract class AuthRepository{
  Future<UserEntity> logIn({
    required String email,
    required String password,
  });
  Future<void> signUp({
    required String name,
    required String email,
    required String pass,
    File? photo,
  });

  Future<UserEntity> getProfile();
  Future<void> logout();
  Future<bool> isLoggedIn();

}