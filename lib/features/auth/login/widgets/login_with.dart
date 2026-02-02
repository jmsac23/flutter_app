import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';

class LoginWith extends StatelessWidget {
  const LoginWith({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Google button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: Image.asset('assets/icons/google.png'),
            label: Text(
              'Continue with Google',
              style: TextStyle(
                color: Color.fromRGBO(30, 64, 175, 1),
                fontWeight: FontWeightManager.medium,
              ),
            ),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
              ),
              side: const BorderSide(color: Color.fromRGBO(30, 64, 175, 1)),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Facebook button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: Image.asset('assets/icons/facebook.png'),
            label: const Text(
              'Continue with Facebook',
              style: TextStyle(
                color: Color.fromRGBO(30, 64, 175, 1),
                fontWeight: FontWeightManager.medium,
              ),
            ),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
              ),
              side: const BorderSide(color: Color.fromRGBO(30, 64, 175, 1)),
            ),
          ),
        ),
      ],
    );
  }
}
