class UserModel{
  final String name;
  final String pass;
  final String email;
  final String? photo;
  final String createdAt;
  final String? updatedAt;

  UserModel({
    required this.name,
    required this.pass,
    required this.email,
    this.photo,
    required this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['username'],
    pass: json['password'],
    email: json['email'],
    photo: json['photo'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'username': name,
    'password': pass,
    'email': email,
    'photo': photo,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}