import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _accessTokenKey = 'jwt_access_token';
  static const String _refreshTokenKey = 'jwt_refresh_token';
  static const String _registeredUsersKey = 'registered_users_map';

  static Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenKey, accessToken);
    await prefs.setString(_refreshTokenKey, refreshToken);
  }

  static Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accessTokenKey);
  }

  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshTokenKey);
  }

  static Future<void> saveRegisteredUser({
    required String username,
    required String password,
    required String phone,
    required String gender,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_registeredUsersKey) ?? [];
    users.add('$username:$password:$phone:$gender');
    await prefs.setStringList(_registeredUsersKey, users);
  }

  static Future<bool> validateLocalLogin(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_registeredUsersKey) ?? [];
    for (var u in users) {
      final parts = u.split(':');
      if (parts.length >= 2 && parts[0] == username && parts[1] == password) {
        return true;
      }
    }
    return false;
  }

  static Future<UserModel?> getLocalUser(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_registeredUsersKey) ?? [];
    for (var u in users) {
      final parts = u.split(':');
      if (parts.isNotEmpty && parts[0] == username) {
        final phone = parts.length > 2 ? parts[2] : '+1-555-0199';
        final gender = parts.length > 3 ? parts[3] : 'male';
        return UserModel(
          id: 999,
          firstName: username,
          lastName: '',
          email: '$username@example.com',
          phone: phone,
          image: gender == 'female'
              ? 'https://avatar.iran.liara.run/public/girl'
              : 'https://avatar.iran.liara.run/public/boy',
          username: username,
          gender: gender,
          department: 'Registered Employee',
        );
      }
    }
    return null;
  }

  static Future<List<UserModel>> getRegisteredUsersAsModels() async {
    final prefs = await SharedPreferences.getInstance();
    final usersList = prefs.getStringList(_registeredUsersKey) ?? [];
    List<UserModel> models = [];
    for (int i = 0; i < usersList.length; i++) {
      final parts = usersList[i].split(':');
      final username = parts.isNotEmpty ? parts[0] : 'User';
      final phone = parts.length > 2 ? parts[2] : '+1-555-0199';
      final gender = parts.length > 3 ? parts[3] : 'male';
      models.add(UserModel(
        id: 9000 + i,
        firstName: username,
        lastName: '(Local)',
        email: '$username@example.com',
        phone: phone,
        image: gender == 'female'
            ? 'https://avatar.iran.liara.run/public/girl'
            : 'https://avatar.iran.liara.run/public/boy',
        username: username,
        gender: gender,
        department: 'Registered Employee',
      ));
    }
    return models;
  }

  static Future<void> clearAuth() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessTokenKey);
    await prefs.remove(_refreshTokenKey);
  }

  static Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
