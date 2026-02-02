import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/routes/route_manager.dart';

class SignUpBottom extends StatelessWidget {
  const SignUpBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppPadding.p24),
      child: Center(
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: FontSize.s14,
              color: Color.fromRGBO(100, 116, 139, 1),
            ),
            children: [
              const TextSpan(text: 'Already have an account? '),
              TextSpan(
                text: 'Sign in',
                style: const TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: Color.fromRGBO(30, 64, 175, 1),
                  color: Color.fromRGBO(30, 64, 175, 1),
                  fontWeight: FontWeight.bold,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.pushNamed(context, Routes.loginRoute);
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
