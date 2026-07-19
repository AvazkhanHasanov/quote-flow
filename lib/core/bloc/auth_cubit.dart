// auth_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/storage_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final StorageService _storage;

  AuthCubit(this._storage) : super(const AuthState()) {
    _checkAuth();
  }

  void _checkAuth() {
    final isLogin = _storage.getIsLogin();
    emit(state.copyWith(isLoggedIn: isLogin));
  }

  Future<void> login({
    required String accessToken,
    required String refreshToken,
  }) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await _storage.saveToken(accessToken);

      await _storage.saveIsLogin(true);
      emit(state.copyWith(isLoggedIn: true, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await _storage.deleteToken();
      await _storage.saveIsLogin(false);
      emit(state.copyWith(isLoggedIn: false, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}