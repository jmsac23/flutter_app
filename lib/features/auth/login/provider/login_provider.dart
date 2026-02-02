import 'package:flutter/foundation.dart';
import 'package:flutter_app/features/auth/login/data/login_api_service.dart';

class LoginProvider extends ChangeNotifier {
  final LoginApiService _api;

  LoginProvider(this._api);

  String _email = '';
  String _password = '';
  bool _submitted = false;
  bool _isLoading = false;
  String? _errorMessage;
  String? _token;
  bool _apiError = false;

  // Getter
  String get email => _email;
  String get password => _password;

  bool get isEmailValid => _email.contains('@');
  bool get isPasswordValid => _password.isNotEmpty;

  bool get canSubmit => _email.isNotEmpty && _password.isNotEmpty;

  bool get showEmailError => _submitted && (!isEmailValid || _apiError);

  bool get showPasswordError => _submitted && (!isPasswordValid || _apiError);

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get token => _token;

  void setEmail(String value) {
    _email = value;
    _apiError = false;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    _apiError = false;

    if (_submitted) {
      _submitted = false;
    }
    notifyListeners();
  }

  void submit() {
    _submitted = true;
    notifyListeners();
  }

  // === Call API login ====
  Future<bool> login() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _api.login(email: _email, password: _password);

      final statusCode = result['statusCode'];
      final body = result['body'];

      if (statusCode == 200) {
        _token = body['token'];
        _apiError = false;
        return true;
      } else {
        _submitted = true;
        _apiError = true;
        _errorMessage = body['error'] ?? 'Login failed';
        return false;
      }
    } catch (e) {
      _submitted = true;
      _apiError = true;
      _errorMessage = 'Something went wrong. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
