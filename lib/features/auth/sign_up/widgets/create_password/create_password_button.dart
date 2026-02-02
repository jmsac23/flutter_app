import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_app/routes/route_manager.dart';
import 'package:provider/provider.dart';

class CreatePasswordButton extends StatelessWidget {
  const CreatePasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SignUpProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: EdgeInsetsGeometry.only(bottom: AppPadding.p15),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: provider.canPasswordSubmit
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
                onPressed: provider.canPasswordSubmit
                    ? () {
                        Navigator.pushNamed(context, Routes.profileRoute);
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
                  'Sign Up',
                  style: TextStyle(
                    fontSize: FontSize.s14,
                    color: Colors.white,
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
