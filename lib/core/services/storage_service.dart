import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  final SharedPreferences _prefs;
  final FlutterSecureStorage _secureStorage;

  StorageService({required SharedPreferences prefs, required FlutterSecureStorage secureStorage})
    : _prefs = prefs,
      _secureStorage = secureStorage;

  // Language
  static const _langKey = 'language_code';

  Future<void> saveLanguage(String langCode) async => await _prefs.setString(_langKey, langCode);

  String? getLanguage() => _prefs.getString(_langKey);

  // Theme
  static const _themeKey = 'theme_mode';

  Future<void> saveTheme(String theme) async => await _prefs.setString(_themeKey, theme);

  String? getTheme() => _prefs.getString(_themeKey);

  // Auth
  static const _isLoginKey = 'is_login';

  Future<void> saveIsLogin(bool value) async => await _prefs.setBool(_isLoginKey, value);

  bool getIsLogin() => _prefs.getBool(_isLoginKey) ?? false;

  Future<void> saveToken(String token) async => await _secureStorage.write(key: 'token', value: token);

  Future<String?> getToken() async => await _secureStorage.read(key: 'token');

  Future<void> deleteToken() async => await _secureStorage.delete(key: 'token');

  Future<void> saveCredentials(String username, String password) async {
    await _secureStorage.write(key: 'username', value: username);
    await _secureStorage.write(key: 'password', value: password);
  }

  bool getIsOnboarded() => _prefs.getBool('is_onboarded') ?? false;

  Future<void> saveIsOnboarded(bool value) async => await _prefs.setBool('is_onboarded', value);

  // Favorites
  static const _favoritesKey = 'favorite_quotes';

  Future<void> saveFavorites(List<Map<String, dynamic>> favorites) async {
    final strings = favorites.map((e) => jsonEncode(e)).toList();
    await _prefs.setStringList(_favoritesKey, strings);
  }

  List<Map<String, dynamic>> getFavorites() {
    final strings = _prefs.getStringList(_favoritesKey) ?? [];
    return strings.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
  }

  Future<void> clearAll() async {
    await _prefs.clear();
    await _secureStorage.deleteAll();
  }
}
