import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/login/widgets/login_body.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
          child: LoginBody(),
        ),
      ),
    );
  }
}
