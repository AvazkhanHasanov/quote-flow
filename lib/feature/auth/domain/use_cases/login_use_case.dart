import '../../../../core/utils/result.dart';
import '../entities/login_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repo;

  LoginUseCase({required AuthRepository repo}) : _repo = repo;

  Future<Result<LoginEntity>> call({required String username, required String password}) async {
    final result = await _repo.login(username: username, password: password);
    return result.fold((error) => Result.error(error), (data) => Result.ok(data));
  }
}
