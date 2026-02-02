import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/otp/provider/otp_provider.dart';
import 'package:flutter_app/routes/route_manager.dart';
import 'package:provider/provider.dart';

class OtpButton extends StatelessWidget {
  final bool isFromLogin;
  const OtpButton({required this.isFromLogin, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OtpProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 52,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: provider.isOtpComplete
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
                  onPressed: provider.isOtpComplete
                      ? () {
                          // context.read<OtpProvider>().clearOtp();
                          isFromLogin
                              ? Navigator.pushNamed(context, Routes.homeRoute)
                              : Navigator.pushNamed(
                                  context,
                                  Routes.createPasswordRote,
                                );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    disabledBackgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSize.s25),
                    ),
                  ),
                  child: Text(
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

            SizedBox(height: AppSize.s15),

            // Resend
            TextButton(
              onPressed: () {
                provider.resetTimer();
              },
              child: Text(
                'Resend Code',
                style: TextStyle(
                  color: Color.fromRGBO(30, 64, 175, 1),
                  fontWeight: FontWeightManager.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
