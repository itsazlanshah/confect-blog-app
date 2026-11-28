import 'package:flutter/foundation.dart';
import 'package:confect_app/feature/auth/domain/user_model.dart';

part 'auth_credential.dart';

class MockAuthRepository {
  static _AuthCredential? _currentUser;
  static String? _currentUserId;
  static final ValueNotifier<UserModel?> currentUserNotifier =
      ValueNotifier<UserModel?>(null);
  static UserModel? get currentUser =>
      _currentUser?.toUserModel(id: _currentUserId);

  static final List<_AuthCredential> _registeredUsers = [
    _AuthCredential(
      id: 'u_admin',
      fullName: 'Admin User',
      email: 'admin@confect.com',
      username: 'admin',
      password: '123456',
    ),
    _AuthCredential(
      id: 'u_azlan',
      fullName: 'Azlan Shah',
      email: 'azlan@confect.com',
      username: 'itsazlan',
      password: '123456',
      isNewUser: false,
    ),
  ];
  static Future<UserModel> signIn(String identifier, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final credential = _AuthCredential.findByIdentifier(
      _registeredUsers,
      identifier,
    );
    if (credential == null) {
      throw Exception('No account found with this email or username.');
    }
    if (credential.password != password) {
      throw Exception('Incorrect password. Please try again.');
    }
    _currentUser = credential;
    _currentUserId = credential.id;
    _publishCurrentUser();
    return currentUser!;
  }

  static Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final trimmedName = fullName.trim();
    final trimmedEmail = email.trim();
    final trimmedUsername = username.trim().replaceFirst(RegExp(r'^@'), '');
    if (trimmedName.isEmpty ||
        trimmedEmail.isEmpty ||
        trimmedUsername.isEmpty ||
        password.isEmpty) {
      throw Exception('Please complete all fields.');
    }
    if (_registeredUsers.any(
      (user) => user.email.toLowerCase() == trimmedEmail.toLowerCase(),
    )) {
      throw Exception('Email is already registered. Please log in.');
    }
    if (_registeredUsers.any(
      (user) => user.username.toLowerCase() == trimmedUsername.toLowerCase(),
    )) {
      throw Exception('Username is already taken. Please choose another.');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters.');
    }

    final credential = _AuthCredential(
      fullName: trimmedName,
      email: trimmedEmail,
      username: trimmedUsername,
      password: password,
      isNewUser: true,
    );
    _registeredUsers.add(credential);
    _currentUser = credential;
    _currentUserId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    _publishCurrentUser();
    return currentUser!;
  }

  static Future<bool> checkEmailExists(String emailOrUsername) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _AuthCredential.findByIdentifier(
          _registeredUsers,
          emailOrUsername,
        ) !=
        null;
  }

  static Future<void> sendOtp(String email) =>
      Future<void>.delayed(const Duration(milliseconds: 400));

  static Future<bool> verifyOtp(String code) async =>
      await Future<void>.delayed(
        const Duration(milliseconds: 400),
      ).then((_) => code.length == 4);

  static Future<void> updateProfile({
    required String name,
    required String username,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final user = _currentUser;
    if (user == null) throw Exception('No signed-in user to update.');
    final trimmedName = name.trim();
    final trimmedUsername = username.trim().replaceFirst(RegExp(r'^@'), '');
    if (trimmedName.isEmpty || trimmedUsername.isEmpty) {
      throw Exception('Name and username are required.');
    }
    final usernameTaken = _registeredUsers.any(
      (registeredUser) =>
          !identical(registeredUser, user) &&
          registeredUser.username.toLowerCase() ==
              trimmedUsername.toLowerCase(),
    );
    if (usernameTaken) throw Exception('Username is already taken.');
    user
      ..fullName = trimmedName
      ..username = trimmedUsername
      ..isNewUser = false;
    _publishCurrentUser();
  }

  static Future<UserModel> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (newPassword.length < 6) {
      throw Exception('Password must be at least 6 characters.');
    }
    final user = _AuthCredential.findByIdentifier(_registeredUsers, email);
    if (user == null) throw Exception('No account found with this email.');
    user.password = newPassword;
    _currentUser = user;
    _currentUserId = user.id;
    _publishCurrentUser();
    return currentUser!;
  }

  static void signOut() {
    _currentUser = null;
    _currentUserId = null;
    _publishCurrentUser();
  }

  static void _publishCurrentUser() {
    currentUserNotifier.value = currentUser;
  }
}
