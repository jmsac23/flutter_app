import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_app/features/auth/sign_up/widgets/sign_up/sign_up_body.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
          child: ChangeNotifierProvider(
            create: (_) => SignUpProvider(),
            child: const SignUpBody(),
          ),
        ),
      ),
    );
  }
}
