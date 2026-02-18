import 'package:hive/hive.dart';

import '../../domain/entities/auth_session.dart';
import '../../domain/entities/user_role.dart';
import '../models/auth_user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession(AuthSession session);
  Future<AuthSession?> getSavedSession();
  Future<void> clearSession();

  Future<void> signupUser(String username, String password);
  Future<bool> validateUser(String username, String password);
  Future<bool> userExists(String username);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box box;

  AuthLocalDataSourceImpl(this.box);

  static const String sessionRoleKey = 'session_role';
  static const String sessionUsernameKey = 'session_username';
  static const String usersKey = 'users';

  @override
  Future<void> saveSession(AuthSession session) async {
    await box.put(sessionRoleKey, session.role.name);
    await box.put(sessionUsernameKey, session.username);
  }

  @override
  Future<AuthSession?> getSavedSession() async {
    final roleString = box.get(sessionRoleKey)?.toString();
    final username = box.get(sessionUsernameKey)?.toString();

    if (roleString == null || username == null || username.isEmpty) {
      return null;
    }

    final role = UserRole.values.where((item) => item.name == roleString);
    if (role.isEmpty) return null;

    return AuthSession(role: role.first, username: username);
  }

  @override
  Future<void> clearSession() async {
    await box.delete(sessionRoleKey);
    await box.delete(sessionUsernameKey);
  }

  @override
  Future<void> signupUser(String username, String password) async {
    final users = _getUsers();
    users.add(AuthUserModel(username: username, password: password));
    await box.put(usersKey, users.map((user) => user.toMap()).toList());
  }

  @override
  Future<bool> validateUser(String username, String password) async {
    final users = _getUsers();
    return users.any(
      (user) => user.username == username && user.password == password,
    );
  }

  @override
  Future<bool> userExists(String username) async {
    final users = _getUsers();
    return users.any((user) => user.username == username);
  }

  List<AuthUserModel> _getUsers() {
    final rawUsers = (box.get(usersKey, defaultValue: <dynamic>[]) as List)
        .toList();

    return rawUsers
        .whereType<Map>()
        .map((map) => AuthUserModel.fromMap(map))
        .toList();
  }
}
