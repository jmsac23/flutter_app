import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';

class TermsCheckbox extends StatefulWidget {
  const TermsCheckbox({super.key});

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  bool agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: agreeToTerms,
          onChanged: (value) {
            setState(() {
              agreeToTerms = value ?? false;
            });
          },
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: AppPadding.p12),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(color: Color.fromRGBO(0, 0, 0, 0.867)),

                children: [
                  TextSpan(
                    text: 'I have read and agree to the ',
                    style: TextStyle(
                      color: Color.fromRGBO(100, 116, 139, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: 'Terms of Use, ',
                    style: TextStyle(
                      color: Color.fromRGBO(30, 64, 175, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: 'Privacy Policy, ',
                    style: TextStyle(
                      color: Color.fromRGBO(30, 64, 175, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: 'Community Guidelines, ',
                    style: TextStyle(
                      color: Color.fromRGBO(30, 64, 175, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: 'and ',
                    style: TextStyle(
                      color: Color.fromRGBO(100, 116, 139, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: 'Cookie Policy.',
                    style: TextStyle(
                      color: Color.fromRGBO(30, 64, 175, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
