import 'package:flutter/material.dart';

class SignUpProvider extends ChangeNotifier {
  String _email = '';
  bool _submitted = false;

  // Getter
  String get email => _email;

  bool get canSubmit => _email.isNotEmpty && isEmailValid;

  bool get isEmailValid {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    return emailRegex.hasMatch(_email);
  }

  bool get showError {
    return _submitted && !isEmailValid;
  }

  // Setter
  void setEmail(String value) {
    _email = value;

    if (_submitted) {
      _submitted = false;
    }

    notifyListeners();
  }

  void submit() {
    _submitted = true;
    notifyListeners();
  }

  // ===== Create Password =====

  String _password = '';

  String get password => _password;

  bool get canPasswordSubmit => _password.isNotEmpty && isPasswordValid;

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  bool get hasMinLength => _password.length >= 8;
  bool get hasUppercase => _password.contains(RegExp(r'[A-Z]'));
  bool get hasAlphanumeric =>
      _password.contains(RegExp(r'[a-zA-Z]')) &&
      _password.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => _password.contains(RegExp(r'[!@#\$&\-]'));

  bool get isPasswordValid =>
      hasMinLength && hasUppercase && hasAlphanumeric && hasSpecialChar;
}
