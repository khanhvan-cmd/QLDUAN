import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';
import '../models/user_model.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  // Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token Management
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConfig.tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConfig.tokenKey);
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: AppConfig.tokenKey);
  }

  // Refresh Token
  Future<void> saveRefreshToken(String refreshToken) async {
    await _secureStorage.write(key: AppConfig.refreshTokenKey, value: refreshToken);
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: AppConfig.refreshTokenKey);
  }

  Future<void> deleteRefreshToken() async {
    await _secureStorage.delete(key: AppConfig.refreshTokenKey);
  }

  // User Data
  Future<void> saveUser(UserModel user) async {
    final userJson = jsonEncode(user.toJson());
    await _prefs?.setString(AppConfig.userKey, userJson);
  }

  Future<UserModel?> getUser() async {
    final userJson = _prefs?.getString(AppConfig.userKey);
    if (userJson != null) {
      return UserModel.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  Future<void> deleteUser() async {
    await _prefs?.remove(AppConfig.userKey);
  }

  // User Role
  Future<void> saveUserRole(String role) async {
    await _prefs?.setString(AppConfig.roleKey, role);
  }

  Future<String?> getUserRole() async {
    return _prefs?.getString(AppConfig.roleKey);
  }

  // Login Status
  Future<void> setLoggedIn(bool isLoggedIn) async {
    await _prefs?.setBool(AppConfig.isLoggedInKey, isLoggedIn);
  }

  Future<bool> isLoggedIn() async {
    return _prefs?.getBool(AppConfig.isLoggedInKey) ?? false;
  }

  // Clear all data (logout)
  Future<void> clearAll() async {
    await deleteToken();
    await deleteRefreshToken();
    await deleteUser();
    await setLoggedIn(false);
    await _prefs?.remove(AppConfig.roleKey);
  }

  // General Storage Methods
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  Future<void> setDouble(String key, double value) async {
    await _prefs?.setDouble(key, value);
  }

  double? getDouble(String key) {
    return _prefs?.getDouble(key);
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  Future<void> clear() async {
    await _prefs?.clear();
  }
}