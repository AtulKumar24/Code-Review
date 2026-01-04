import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/domain/entities/userentity.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> call(String email, String password) {
    return repository.logIn(
      email: email,
      password: password,
    );
  }
}
