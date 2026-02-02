import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/login/provider/login_provider.dart';
import 'package:flutter_app/widgets/dialogs/forgot_password_dialog.dart';
import 'package:flutter_app/widgets/form_fields.dart';
import 'package:flutter_app/features/auth/login/widgets/login_with.dart';
import 'package:flutter_app/widgets/terms_checkbox.dart' show TermsCheckbox;
import 'package:flutter_app/routes/route_manager.dart';
import 'package:provider/provider.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(
      builder: (context, provider, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSize.s30),

            // Title
            Text(
              'Login',
              style: TextStyle(
                fontSize: FontSize.s25,
                fontWeight: FontWeightManager.bold,
                color: Color.fromRGBO(30, 41, 59, 1),
              ),
            ),

            SizedBox(height: AppSize.s25),

            // Email
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Mobile number or Email',
                    style: TextStyle(
                      color: provider.showEmailError
                          ? Color.fromRGBO(239, 68, 68, 1)
                          : const Color.fromRGBO(71, 85, 105, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: '*',
                    style: TextStyle(
                      color: const Color.fromRGBO(244, 67, 54, 1),
                    ),
                  ),
                ],
              ),
              style: TextStyle(fontSize: FontSize.s16),
            ),

            SizedBox(height: 8),
            FormFields(
              hintText: 'Enter your Mobile number or Email',
              controller: emailController,
              onChanged: (value) {
                context.read<LoginProvider>().setEmail(value);
              },
              hasError: provider.showEmailError,
              errorText: 'Ensure that you’re entering the correct email',
            ),

            const SizedBox(height: 20),

            // Password
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Password',
                    style: TextStyle(
                      color: provider.showPasswordError
                          ? Color.fromRGBO(239, 68, 68, 1)
                          : const Color.fromRGBO(71, 85, 105, 1),
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  TextSpan(
                    text: '*',
                    style: TextStyle(
                      color: const Color.fromRGBO(244, 67, 54, 1),
                    ),
                  ),
                ],
              ),
              style: TextStyle(fontSize: FontSize.s16),
            ),

            SizedBox(height: AppPadding.p8),
            FormFields(
              hintText: 'Enter your password here',
              controller: passwordController,
              onChanged: (value) {
                context.read<LoginProvider>().setPassword(value);
              },
              obscureText: true,
              showSuffixIcon: true,
              hasError: provider.showPasswordError,
              errorText: 'Password is required',
            ),

            // Forgot password
            Padding(
              padding: const EdgeInsets.only(bottom: AppPadding.p16),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    showForgotPasswordDialog(context, () {});
                  },
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: Color.fromRGBO(30, 64, 175, 1),
                      color: Color.fromRGBO(30, 64, 175, 1),
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ),
            ),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: provider.canSubmit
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
                  onPressed: provider.isLoading
                      ? null
                      : () async {
                          provider.submit();

                          if (!provider.canSubmit) return;

                          final success = await provider.login();

                          if (success && context.mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              Routes.otpRoute,
                              arguments: true,
                            );
                          }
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
                  child: provider.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: FontSize.s14,
                            color: Colors.white,
                            fontWeight: FontWeightManager.medium,
                          ),
                        ),
                ),
              ),
            ),

            SizedBox(height: AppSize.s20),

            // Terms and Sign Up
            TermsCheckbox(),

            //Sign Up
            Padding(
              padding: EdgeInsets.all(AppPadding.p15),
              child: Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(color: Color.fromRGBO(100, 116, 139, 1)),
                    children: [
                      TextSpan(text: "Don’t have an account yet? "),
                      TextSpan(
                        text: 'Sign up',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: Color.fromRGBO(30, 64, 175, 1),
                          color: Color.fromRGBO(30, 64, 175, 1),
                          fontSize: FontSize.s14,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(context, Routes.signUpRoute);
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: AppSize.s20),

            // Login with ...
            LoginWith(),
          ],
        );
      },
    );
  }
}
