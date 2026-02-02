import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';

class OptDescription extends StatelessWidget {
  const OptDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p15),
      child: Text(
        'Please check your email or message inbox for the OTP. '
        'If you don’t see it, check your spam or junk folder.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: FontSize.s14,
          color: Color.fromRGBO(100, 116, 139, 1),
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
