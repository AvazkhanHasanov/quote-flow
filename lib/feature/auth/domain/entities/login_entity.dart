class LoginEntity {
  final int statusCode;
  final String message;
  final LoginDataEntity data;

  const LoginEntity({
    required this.statusCode,
    required this.message,
    required this.data,
  });
}

class LoginDataEntity {
  final String token;

  const LoginDataEntity({
    required this.token,
  });
}
