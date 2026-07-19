import 'package:equatable/equatable.dart';

class LoginResponseEntity extends Equatable {
  final int? statusCode;
  final String? message;
  final LoginDataEntity? data;

  const LoginResponseEntity({
    this.statusCode,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [statusCode, message, data];
}

class LoginDataEntity extends Equatable {
  final String token;

  const LoginDataEntity({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
