import '../../domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({
    required super.statusCode,
    required super.message,
    required super.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      statusCode: json['statusCode'],
      message: json['message'],
      data: LoginDataModel.fromJson(json['data']),
    );
  }
}

class LoginDataModel extends LoginDataEntity {
  const LoginDataModel({
    required super.token,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      token: json['token'],
    );
  }
}
