import 'package:shared_preferences/shared_preferences.dart';
import 'package:spendwise/data/services/api_service.dart';

class AuthRepository {
  static const String _tokenKey = 'auth_token';
  static final prefs = SharedPreferences.getInstance();

  Future<bool> isLoggedIn() async {
    final token = (await prefs).getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }

  Future<void> saveToken(String token) async {
    await (await prefs).setString(_tokenKey, token);
  }

  Future<void> clearToken() async {
    await (await prefs).remove(_tokenKey);
  }

  Future<String?> getToken() async {
    return (await prefs).getString(_tokenKey);
  }

  // Login method
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await ApiService.login(email: email, password: password);

    if (response['success'] == true) {
      // Extract token from response
      // Try multiple possible locations for the token
      final data = response['data'] as Map<String, dynamic>;

      // Check various possible token field names
      final token =
          data['token'] ??
          data['accessToken'] ??
          data['access_token'] ??
          data['access_token'] ??
          data['auth_token'] ??
          data['jwt'] ??
          data['jwt_token'];

      if (token != null && token.toString().isNotEmpty) {
        await saveToken(token.toString());
        return {'success': true, 'token': token.toString()};
      }

      // If no token found, print the response for debugging
      print('⚠️ Token not found in response. Response data: $data');
      return {
        'success': false,
        'error':
            'Token not found in response. Please check API response structure.',
      };
    } else {
      return {'success': false, 'error': response['error'] ?? 'Login failed'};
    }
  }

  // Register method
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await ApiService.register(
      email: email,
      password: password,
      name: name,
    );

    if (response['success'] == true) {
      // Extract token from response
      // Try multiple possible locations for the token
      final data = response['data'] as Map<String, dynamic>;

      // Check various possible token field names
      final token =
          data['token'] ??
          data['accessToken'] ??
          data['access_token'] ??
          data['access_token'] ??
          data['auth_token'] ??
          data['jwt'] ??
          data['jwt_token'];

      if (token != null && token.toString().isNotEmpty) {
        await saveToken(token.toString());
        return {'success': true, 'token': token.toString()};
      }

      // If no token found, print the response for debugging
      print('⚠️ Token not found in response. Response data: $data');
      return {
        'success': false,
        'error':
            'Token not found in response. Please check API response structure.',
      };
    } else {
      return {
        'success': false,
        'error': response['error'] ?? 'Registration failed',
      };
    }
  }
}
