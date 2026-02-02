import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileProvider extends ChangeNotifier {
  final int totalSteps = 3;
  int _currentStep = 0;
  int get currentStep => _currentStep;
  double get progress => totalSteps <= 1 ? 0 : _currentStep / (totalSteps - 1);
  bool get isLastStep => _currentStep == totalSteps - 1;

  final PageController pageController = PageController(initialPage: 0);
  void nextStep() {
    if (_currentStep < totalSteps - 1) {
      _currentStep++;

      if (pageController.hasClients) {
        pageController.animateToPage(
          _currentStep,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }

      notifyListeners();
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;

      if (pageController.hasClients) {
        pageController.animateToPage(
          _currentStep,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }

      notifyListeners();
    }
  }

  // ===== Create Username =====
  String _username = '';
  bool _usernameSubmitted = false;

  // Getter
  String get username => _username;

  // bool get canPasswordSubmit => _username.isNotEmpty && isUsernameValid;

  bool get canUsernameSubmit => _username.isNotEmpty && isUsernameValid;
  bool get showUsernameError => _usernameSubmitted && !isUsernameValid;

  void setUsername(String value) {
    _username = value;

    if (_usernameSubmitted) {
      _usernameSubmitted = false;
    }

    notifyListeners();
  }

  void submitUsername() {
    _usernameSubmitted = true;
    notifyListeners();
  }

  bool get hasMinLength => _username.length >= 8;
  bool get hasUppercase => _username.contains(RegExp(r'[A-Z]'));
  bool get hasAlphanumeric =>
      _username.contains(RegExp(r'[a-zA-Z]')) &&
      _username.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => _username.contains(RegExp(r'[!@#\$&\-]'));

  bool get isUsernameValid =>
      hasMinLength && hasUppercase && hasAlphanumeric && hasSpecialChar;

  // ===== Take photo and Upload photo =====
  final ImagePicker _picker = ImagePicker();

  File? _profileImage;

  File? get profileImage => _profileImage;
  bool get hasImage => _profileImage != null;

  Future<void> takePhoto() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image != null) {
      _profileImage = File(image.path);
      notifyListeners();
    }
  }

  Future<void> uploadPhoto() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      _profileImage = File(image.path);
      notifyListeners();
    }
  }

  void removePhoto() {
    _profileImage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    _profileImage = null;
    super.dispose();
  }
}
