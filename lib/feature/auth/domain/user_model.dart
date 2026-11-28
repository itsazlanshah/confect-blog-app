class UserModel {
  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.fullName,
    this.avatarUrl,
    this.isNewUser = false,
  });

  final String id;
  final String email;
  final String username;
  final String fullName;
  final String? avatarUrl;
  final bool isNewUser;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    email: json['email'] as String,
    username: json['username'] as String,
    fullName: json['fullName'] as String,
    avatarUrl: json['avatarUrl'] as String?,
    isNewUser: json['isNewUser'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'username': username,
    'fullName': fullName,
    'avatarUrl': avatarUrl,
    'isNewUser': isNewUser,
  };
}
