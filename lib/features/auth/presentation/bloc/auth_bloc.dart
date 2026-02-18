import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<SelectRoleEvent>(_onSelectRole);
    on<LoginEvent>(_onLogin);
    on<SignupEvent>(_onSignup);
    on<BackToRoleSelectionEvent>(_onBackToRoleSelection);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final savedSession = await repository.getSavedSession();

    if (savedSession != null) {
      emit(
        AuthAuthenticated(role: savedSession.role, username: savedSession.username),
      );
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onSelectRole(
    SelectRoleEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthRoleSelected(role: event.role));
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final session = await repository.login(
        role: event.role,
        username: event.username,
        password: event.password,
      );

      emit(AuthAuthenticated(role: session.role, username: session.username));
    } catch (e) {
      emit(AuthRoleSelected(role: event.role, errorMessage: e.toString()));
    }
  }

  Future<void> _onSignup(SignupEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      await repository.signup(username: event.username, password: event.password);

      emit(
        const AuthRoleSelected(
          role: UserRole.user,
          successMessage: 'Signup successful. Please login.',
        ),
      );
    } catch (e) {
      emit(AuthRoleSelected(role: UserRole.user, errorMessage: e.toString()));
    }
  }

  Future<void> _onBackToRoleSelection(
    BackToRoleSelectionEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthUnauthenticated());
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    await repository.clearSession();
    emit(AuthUnauthenticated());
  }
}
