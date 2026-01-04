import 'package:codereview/data/models/usermodel.dart';
import 'package:codereview/data/models/userprofile.dart';
import 'package:codereview/domain/entities/userentity.dart';

class UserMapper {

  static UserEntity toEntity(UserProfile model) =>
      UserEntity(
        name: model.username,
        email: model.email,
        photo: model.photo,
      );

  static UserProfile toModel(UserEntity entity) =>
      UserProfile(
          username: entity.name,
          email: entity.email,
          photo: entity.photo,
          createdAt: DateTime.now().toString(),
      );

}
