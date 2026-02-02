import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/features/auth/otp/widgets/opt_description.dart';
import 'package:flutter_app/features/auth/otp/widgets/opt_timer.dart';
import 'package:flutter_app/features/auth/otp/widgets/otp_button.dart';
import 'package:flutter_app/features/auth/otp/widgets/otp_input_box.dart';

class OtpBody extends StatelessWidget {
  final bool isFromLogin;
  const OtpBody({required this.isFromLogin, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color.fromRGBO(148, 163, 184, 1),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'OTP',
          style: TextStyle(
            fontWeight: FontWeightManager.bold,
            fontSize: FontSize.s18,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color.fromRGBO(66, 66, 87, 1),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              OptDescription(),
              OtpInputRow(),
              OtpTimer(),
              OtpButton(isFromLogin: isFromLogin),
            ],
          ),
        ),
      ),
    );
  }
}
