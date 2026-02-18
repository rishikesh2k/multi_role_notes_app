import '../../domain/entities/auth_session.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl(this.localDataSource);

  @override
  Future<AuthSession?> getSavedSession() async {
    return localDataSource.getSavedSession();
  }

  @override
  Future<void> saveSession(AuthSession session) async {
    await localDataSource.saveSession(session);
  }

  @override
  Future<void> clearSession() async {
    await localDataSource.clearSession();
  }

  @override
  Future<AuthSession> login({
    required UserRole role,
    required String username,
    required String password,
  }) async {
    if (role == UserRole.admin) {
      if (username != 'admin' || password != 'admin123') {
        throw Exception('Invalid admin credentials');
      }
    } else {
      final isValid = await localDataSource.validateUser(username, password);
      if (!isValid) {
        throw Exception('Invalid username or password');
      }
    }

    final session = AuthSession(role: role, username: username);
    await localDataSource.saveSession(session);
    return session;
  }

  @override
  Future<void> signup({
    required String username,
    required String password,
  }) async {
    final exists = await localDataSource.userExists(username);
    if (exists) {
      throw Exception('Username already exists');
    }

    await localDataSource.signupUser(username, password);
  }
}
