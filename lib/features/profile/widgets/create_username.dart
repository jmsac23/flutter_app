import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_app/widgets/credential_rules.dart';
import 'package:flutter_app/widgets/form_fields.dart';
import 'package:provider/provider.dart';

class CreateUsername extends StatefulWidget {
  const CreateUsername({super.key});

  @override
  State<CreateUsername> createState() => _CreateUsernameState();
}

class _CreateUsernameState extends State<CreateUsername> {
  final TextEditingController usernameController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Username',
                  style: TextStyle(
                    color: Color.fromRGBO(71, 85, 105, 1),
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
            hintText: 'Create your username',
            controller: usernameController,
            onChanged: provider.setUsername,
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

          SizedBox(height: AppPadding.p40),

          // Next Button
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: provider.canUsernameSubmit
                    ? LinearGradient(
                        colors: [
                          Color.fromRGBO(0, 119, 229, 1),
                          Color.fromRGBO(30, 64, 175, 1),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Color.fromRGBO(191, 219, 254, 1),
                          Color.fromRGBO(191, 219, 254, 1),
                        ],
                      ),

                borderRadius: BorderRadius.circular(AppSize.s25),
              ),
              child: ElevatedButton(
                onPressed: provider.canUsernameSubmit
                    ? () {
                        provider.submitUsername();
                        provider.nextStep();
                      }
                    : () {
                        provider.submitUsername();
                      },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  disabledBackgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s25),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    fontSize: FontSize.s14,
                    color: Colors.white,
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
