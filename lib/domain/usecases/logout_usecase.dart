import 'package:codereview/data/repositories/auth_repositories.dart';

class LogoutUseCase{
  final AuthRepository authRepository;

  LogoutUseCase(this.authRepository);

  Future<void> call(){
    return authRepository.logout();
  }
}