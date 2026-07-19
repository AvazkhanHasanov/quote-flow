import '../../../../core/utils/result.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;

  AuthRepositoryImpl({required AuthRemoteDataSource remote}) : _remote = remote;

  @override
  Future<Result<LoginEntity>> login({required String username, required String password}) async {
    final result = await _remote.login(username: username, password: password);
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success),
    );
  }
}
