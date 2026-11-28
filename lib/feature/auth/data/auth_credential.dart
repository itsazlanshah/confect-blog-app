part of 'mock_auth_repository.dart';

class _AuthCredential {
  _AuthCredential({
    this.id,
    required this.fullName,
    required this.email,
    required this.username,
    required this.password,
    this.isNewUser = false,
  });

  final String? id;
  String fullName;
  final String email;
  String username;
  String password;
  bool isNewUser;

  static _AuthCredential? findByIdentifier(
    Iterable<_AuthCredential> users,
    String identifier,
  ) {
    final normalizedIdentifier = identifier.trim().toLowerCase();
    for (final user in users) {
      final normalizedEmail = user.email.toLowerCase();
      final normalizedUsername = user.username.toLowerCase().replaceFirst(
        RegExp(r'^@'),
        '',
      );
      if (normalizedIdentifier == normalizedEmail ||
          normalizedIdentifier == normalizedUsername ||
          normalizedIdentifier == '@$normalizedUsername') {
        return user;
      }
    }
    return null;
  }

  UserModel toUserModel({String? id}) => UserModel(
    id: id ?? 'user_${email.hashCode}',
    email: email,
    username: '@${username.replaceFirst(RegExp(r'^@'), '')}',
    fullName: fullName,
    isNewUser: isNewUser,
  );
}
