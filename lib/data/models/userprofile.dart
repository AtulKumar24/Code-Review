class UserProfile {
  final String username;
  final String email;
  final String? photo;
  final String createdAt;

  UserProfile({
    required this.username,
    required this.email,
    this.photo,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      username: json['username'],
      email: json['email'],
      photo: json['photo'],
      createdAt: json['created_at'],
    );
  }
  Map<String, dynamic> toJson() => {
    'username': username,
    'email': email,
    'photo': photo,
    'created_at': createdAt,
  };

  UserProfile copyWith({
    String? username,
    String? email,
    String? photo,
    String? createdAt,
  }) {
    return UserProfile(
      username: username ?? this.username,
      email: email ?? this.email,
      photo: photo ?? this.photo,
      createdAt: createdAt ?? this.createdAt
    );
  }
}
