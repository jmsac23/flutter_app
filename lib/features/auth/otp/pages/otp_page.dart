import 'package:flutter/material.dart';
import 'package:flutter_app/features/auth/otp/provider/otp_provider.dart';
import 'package:flutter_app/features/auth/otp/widgets/otp_body.dart';
import 'package:provider/provider.dart';

class OtpPage extends StatelessWidget {
  final bool isFromLogin;
  const OtpPage({required this.isFromLogin, super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OtpProvider()..startTimer(),
      child: OtpBody(isFromLogin: isFromLogin),
    );
  }
}
