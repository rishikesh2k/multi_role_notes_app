import 'package:equatable/equatable.dart';

import '../../domain/entities/user_role.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatus extends AuthEvent {}

class SelectRoleEvent extends AuthEvent {
  final UserRole role;

  const SelectRoleEvent(this.role);

  @override
  List<Object?> get props => [role];
}

class LoginEvent extends AuthEvent {
  final UserRole role;
  final String username;
  final String password;

  const LoginEvent({
    required this.role,
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [role, username, password];
}

class SignupEvent extends AuthEvent {
  final String username;
  final String password;

  const SignupEvent({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

class BackToRoleSelectionEvent extends AuthEvent {}

class LogoutEvent extends AuthEvent {}
