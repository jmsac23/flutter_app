import 'dart:async';

import 'package:flutter/material.dart';

class OtpProvider extends ChangeNotifier {
  // ===== Timer =====
  static const int _initialSeconds = 300;
  int _remainingSeconds = _initialSeconds;
  Timer? _timer;

  final void Function(Duration, void Function()) _ticker;

  int get remainingSeconds => _remainingSeconds;
  bool get isExpired => _remainingSeconds == 0;

  // ===== OTP Digits =====
  final List<TextEditingController> controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  OtpProvider({void Function(Duration, void Function())? ticker})
    : _ticker = ticker ?? _defaultTicker {
    for (final controller in controllers) {
      controller.addListener(_onOtpChanged);
    }
  }

  static void _defaultTicker(Duration interval, void Function() onTick) {
    Timer.periodic(interval, (_) => onTick());
  }

  void _onOtpChanged() {
    notifyListeners();
  }

  String get otp => controllers.map((c) => c.text).join();

  bool get isOtpComplete => controllers.every((c) => c.text.isNotEmpty);

  // ===== Actions =====
  void startTimer() {
    _timer?.cancel();
    _remainingSeconds = _initialSeconds;

    _ticker(const Duration(seconds: 1), () {
      if (_remainingSeconds <= 0) {
        _timer?.cancel();
      } else {
        _remainingSeconds--;
        notifyListeners();
      }
    });
  }

  void resetTimer() {
    startTimer();
    clearOtp();
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void clearOtp() {
    for (final controller in controllers) {
      controller.clear();
    }
    notifyListeners();
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    stopTimer();
    super.dispose();
  }
}
