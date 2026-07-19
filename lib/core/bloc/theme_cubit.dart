import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/storage_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final StorageService _storage;
  
  ThemeCubit(this._storage) : super(ThemeMode.system);

  void loadTheme() {
    final saved = _storage.getTheme();
    emit(_toThemeMode(saved));
  }

  Future<void> changeTheme(String code) async {
    await _storage.saveTheme(code);
    emit(_toThemeMode(code));
  }

  ThemeMode _toThemeMode(String? code) => switch (code) {
    'dark'  => ThemeMode.dark,
    'light' => ThemeMode.light,
    _       => ThemeMode.system,
  };
}
