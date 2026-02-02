import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_app/widgets/credential_rules.dart';
import 'package:flutter_app/widgets/form_fields.dart';
import 'package:provider/provider.dart';

class CreatePasswordFields extends StatefulWidget {
  const CreatePasswordFields({super.key});

  @override
  State<CreatePasswordFields> createState() => _CreatePasswordFieldsState();
}

class _CreatePasswordFieldsState extends State<CreatePasswordFields> {
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignUpProvider>();

    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: AppPadding.p30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSize.s30),

          // Title
          Text(
            'Create Password',
            style: TextStyle(
              fontSize: FontSize.s25,
              fontWeight: FontWeightManager.bold,
              color: Color.fromRGBO(30, 41, 59, 1),
            ),
          ),

          SizedBox(height: AppSize.s25),

          // Password
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Password',
                  style: TextStyle(
                    color: const Color.fromRGBO(71, 85, 105, 1),
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
                TextSpan(
                  text: '*',
                  style: TextStyle(color: const Color.fromRGBO(244, 67, 54, 1)),
                ),
              ],
            ),
            style: TextStyle(fontSize: FontSize.s16),
          ),

          SizedBox(height: AppPadding.p8),
          FormFields(
            hintText: 'Enter your password here',
            controller: passwordController,
            onChanged: provider.setPassword,
            obscureText: true,
            showSuffixIcon: true,
          ),

          SizedBox(height: AppSize.s20),

          // Rules
          CredentialRules(
            text: 'Minimum length: 8 characters',
            isValid: provider.hasMinLength,
          ),
          CredentialRules(
            text: '1 uppercase letter',
            isValid: provider.hasUppercase,
          ),
          CredentialRules(
            text: 'Alphanumeric',
            isValid: provider.hasAlphanumeric,
          ),
          CredentialRules(
            text: 'Accepted special characters: ! @ # \$ & -',
            isValid: provider.hasSpecialChar,
          ),
        ],
      ),
    );
  }
}
