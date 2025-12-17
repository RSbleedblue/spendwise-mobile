import 'package:shared_preferences/shared_preferences.dart';
class AuthRepository {
  static const String _tokenKey = 'auth_token';
  static final prefs = SharedPreferences.getInstance();

  Future<bool> isLoggedIn() async {
    final token = (await prefs).getString(_tokenKey);
    return token != null;
  }
  
  Future<void> saveToken(String token) async {
    await (await prefs).setString(_tokenKey, token);
  }

  Future<void> clearToken() async {
    await (await prefs).remove(_tokenKey);
  }
  
}
