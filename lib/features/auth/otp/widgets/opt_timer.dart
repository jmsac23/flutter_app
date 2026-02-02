import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/otp/provider/otp_provider.dart';
import 'package:provider/provider.dart';

class OtpTimer extends StatefulWidget {
  const OtpTimer({super.key});

  @override
  State<OtpTimer> createState() => _OtpTimerState();
}

class _OtpTimerState extends State<OtpTimer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: AppPadding.p30),
      child: Consumer<OtpProvider>(
        builder: (context, provider, _) {
          if (provider.isExpired) {
            return const Text(
              'Code is Expired!',
              style: TextStyle(
                fontSize: 13,
                color: Color.fromRGBO(204, 16, 16, 1),
                fontWeight: FontWeight.bold,
              ),
            );
          }

          return RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 13,
                color: Color.fromRGBO(100, 116, 139, 1),
              ),
              children: [
                const TextSpan(text: 'Code is expiring in '),
                TextSpan(
                  text: '${provider.remainingSeconds} seconds',
                  style: const TextStyle(
                    color: Color.fromRGBO(30, 64, 175, 1),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
