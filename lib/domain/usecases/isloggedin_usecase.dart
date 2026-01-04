import 'package:codereview/data/repositories/auth_repositories.dart';

class IsLoggedInUseCase{
  final AuthRepository authRepository;

  IsLoggedInUseCase(this.authRepository);

  Future<bool> call(){
    return authRepository.isLoggedIn();
  }
}