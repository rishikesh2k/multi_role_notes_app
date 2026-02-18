class AuthUserModel {
  final String username;
  final String password;

  const AuthUserModel({required this.username, required this.password});

  Map<String, dynamic> toMap() {
    return {'username': username, 'password': password};
  }

  factory AuthUserModel.fromMap(Map<dynamic, dynamic> map) {
    return AuthUserModel(
      username: map['username']?.toString() ?? '',
      password: map['password']?.toString() ?? '',
    );
  }
}
