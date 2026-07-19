import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/variables.dart';
import '../../domain/use_cases/login_use_case.dart';
import 'auth_state.dart';

part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;

  AuthBloc({
    required LoginUseCase loginUseCase,
  }) : _loginUseCase = loginUseCase,
       super(AuthState.initial()) {
    on<LoginEvent>(_onLogin);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: Status.loading));

    final result = await _loginUseCase.call(username: event.username, password: event.password);

    result.fold(
      (error) => emit(state.copyWith(status: Status.error, errorMessage: error.toString())),
      (data) => emit(state.copyWith(status: Status.success, loginResponse: data)),
    );
  }
}
