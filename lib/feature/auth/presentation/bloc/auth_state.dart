import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/constants/variables.dart';
import '../../domain/entities/login_entity.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required Status status,
    required LoginEntity? loginResponse,
    required String? errorMessage,
  }) = _AuthState;

  factory AuthState.initial() => const AuthState(
    status: Status.idle,
    loginResponse: null,
    errorMessage: null,
  );
}
