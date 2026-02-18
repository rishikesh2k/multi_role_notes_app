import 'package:equatable/equatable.dart';

import '../../domain/entities/user_role.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthUnauthenticated extends AuthState {}

class AuthRoleSelected extends AuthState {
  final UserRole role;
  final String? errorMessage;
  final String? successMessage;

  const AuthRoleSelected({
    required this.role,
    this.errorMessage,
    this.successMessage,
  });

  @override
  List<Object?> get props => [role, errorMessage, successMessage];
}

class AuthAuthenticated extends AuthState {
  final UserRole role;
  final String username;

  const AuthAuthenticated({required this.role, required this.username});

  @override
  List<Object?> get props => [role, username];
}
