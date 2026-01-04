import 'dart:io';
import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/domain/entities/userentity.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<void> call({
    required String name,
    required String email,
    required String pass,
    File? photo,
  }) {
    return repository.signUp(
      name: name,
      email: email,
      pass: pass,
      photo: photo,
    );
  }
}
