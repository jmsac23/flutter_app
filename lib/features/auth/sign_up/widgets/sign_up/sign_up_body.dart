import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_app/routes/route_manager.dart';
import 'package:flutter_app/widgets/form_fields.dart';
import 'package:flutter_app/widgets/sign_up_bottom.dart';
import 'package:provider/provider.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Consumer<SignUpProvider>(
      builder: (context, provider, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSize.s30),

            // Title
            Text(
              'Sign Up',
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
                      color: provider.showError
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
              hintText: 'Enter your Mobile number or Email',
              controller: emailController,
              onChanged: (value) {
                context.read<SignUpProvider>().setEmail(value);
              },
              hasError: provider.showError,
              errorText: 'Ensure that you’re entering the correct email',
            ),

            SizedBox(height: AppPadding.p40),

            // Button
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
                  onPressed: () {
                    provider.submit();

                    if (!provider.canSubmit) return;

                    // ✅ Continue to next step (OTP)
                    Navigator.pushNamed(
                      context,
                      Routes.otpRoute,
                      arguments: false,
                    );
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

            // const Spacer(),
            SizedBox(
              height: isLandscape
                  ? MediaQuery.of(context).size.height * 0.25
                  : MediaQuery.of(context).size.height * 0.58,
            ),

            SignUpBottom(),
          ],
        );
      },
    );
  }
}
