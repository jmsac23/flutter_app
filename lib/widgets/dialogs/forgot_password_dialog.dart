import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/dialogs/generic_dialog.dart';

void showForgotPasswordDialog(
  BuildContext context,
  void Function()? onPressed,
) {
  showGenericDialog<bool>(
    context: context,
    title: const Text(
      'Terms and Conditions Consent',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    content: const Text(
      'To protect your rights, please read and accept the Terms of Use, '
      'Privacy Policy, Community Guidelines, and Cookie Policy.',
    ),
    optionBuilder: () => [
      {
        'title': 'Forgot Password',
        'value': true,
        'gradient': const LinearGradient(
          colors: [
            Color.fromRGBO(0, 119, 229, 1),
            Color.fromRGBO(30, 64, 175, 1),
          ],
        ),
        'textColor': Colors.white,
      },
      {
        'title': 'Disagree',
        'value': false,
        'textColor': Color.fromRGBO(30, 41, 59, 1),
      },
    ],
  ).then((value) {
    if (value == true) {}
  });
}
