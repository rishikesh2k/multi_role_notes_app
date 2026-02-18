import 'package:equatable/equatable.dart';

import 'user_role.dart';

class AuthSession extends Equatable {
  final UserRole role;
  final String username;

  const AuthSession({required this.role, required this.username});

  @override
  List<Object?> get props => [role, username];
}
