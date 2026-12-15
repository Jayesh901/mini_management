import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isLoggedIn = false;
  String? _errorMessage;
  UserModel? _currentUser;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Check if user was registered locally in this app session/device
      final isLocalValid = await AuthService.validateLocalLogin(username, password);
      if (isLocalValid) {
        _currentUser = UserModel(
          id: 999,
          firstName: username,
          lastName: '',
          email: '$username@example.com',
          phone: '+1-555-0199',
          image: 'https://via.placeholder.com/150',
          username: username,
        );
        final token = 'local_mock_token_$username';
        await AuthService.saveTokens(accessToken: token, refreshToken: token);
        _isLoggedIn = true;
        _isLoading = false;
        notifyListeners();
        return true;
      }

      // 2. Otherwise try DummyJSON API login
      final data = await ApiService.login(username, password);
      final accessToken = data['accessToken'] ?? data['token'] ?? '';
      final refreshToken = data['refreshToken'] ?? '';

      await AuthService.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      _currentUser = await ApiService.getMe(accessToken);
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String username,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newUser = await ApiService.registerUser(
        firstName: firstName,
        lastName: lastName,
        email: email,
        username: username,
        password: password,
      );

      // Save credentials locally so user can log back in later
      await AuthService.saveRegisteredUser(username, password);

      _currentUser = newUser;
      final token = 'local_mock_token_$username';
      await AuthService.saveTokens(accessToken: token, refreshToken: token);

      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  // Check auth on app startup
  Future<void> checkAuth() async {
    _isLoggedIn = await AuthService.isLoggedIn();
    if (_isLoggedIn) {
      try {
        final token = await AuthService.getAccessToken();
        if (token != null) {
          if (token.startsWith('local_mock_token_')) {
            final username = token.replaceFirst('local_mock_token_', '');
            _currentUser = UserModel(
              id: 999,
              firstName: username,
              lastName: '',
              email: '$username@example.com',
              phone: '+1-555-0199',
              image: 'https://via.placeholder.com/150',
              username: username,
            );
          } else {
            _currentUser = await ApiService.getMe(token);
          }
        }
      } catch (_) {
        await logout();
      }
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await AuthService.clearAuth();
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }
}
