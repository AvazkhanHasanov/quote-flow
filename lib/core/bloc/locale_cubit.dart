import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/storage_service.dart';

class LocaleCubit extends Cubit<Locale> {
  final StorageService _storage;
  
  LocaleCubit(this._storage) : super(const Locale('uz'));

  void loadLocale() {
    final saved = _storage.getLanguage();
    emit(Locale(saved ?? 'uz'));
  }

  Future<void> changeLocale(String langCode) async {
    await _storage.saveLanguage(langCode);
    emit(Locale(langCode));
  }
}
