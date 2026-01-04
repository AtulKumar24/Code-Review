class UserEntity{
  final String name;
  final String email;
  final String? photo;
  UserEntity({
    required this.name,
    required this.email,
    this.photo,
});

  UserEntity copyWith({
    String? name,
    String? email,
    String? photo,
}){
  return UserEntity(
    name: name ?? this.name,
    email: email ?? this.email,
    photo: photo ?? this.photo,
  );
}

  @override
  bool operator == (Object other){
    if(identical(this, other)) return true;

    return other is UserEntity &&
      other.name == name &&
      other.email == email &&
      other.photo == photo;
  }

  @override
  int get hashCode{
    return name.hashCode ^
      email.hashCode ^
      photo.hashCode;
  }
}