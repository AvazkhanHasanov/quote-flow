import '../../../../core/utils/result.dart';
import '../entities/login_entity.dart';

abstract interface class AuthRepository {
  Future<Result<LoginEntity>> login({required String username, required String password});
}
