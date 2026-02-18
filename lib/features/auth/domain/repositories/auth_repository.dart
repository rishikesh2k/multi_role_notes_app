import '../entities/user_role.dart';
import '../entities/auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession?> getSavedSession();
  Future<void> saveSession(AuthSession session);
  Future<void> clearSession();

  Future<AuthSession> login({
    required UserRole role,
    required String username,
    required String password,
  });

  Future<void> signup({required String username, required String password});
}
