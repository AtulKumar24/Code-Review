import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/domain/entities/userentity.dart';

class GetProfileUseCase {
  final AuthRepository repository;

  GetProfileUseCase(this.repository);

  Future<UserEntity> call() {
    return repository.getProfile();
  }
}
