

import '../../../../core/client.dart';
import '../../../../core/constants/network_links.dart';
import '../../../../core/utils/result.dart';
import '../model/login_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<Result<LoginModel>> login({required String username, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _client;

  AuthRemoteDataSourceImpl({required ApiClient client}) : _client = client;

  @override
  Future<Result<LoginModel>> login({required String username, required String password}) async {
    final result = await _client.post<Map<String, dynamic>>(
     NetworkLinks.login,
      data: {
        "username": username,
        "password": password
      },
    );
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(LoginModel.fromJson(success)),
    );
  }
}
