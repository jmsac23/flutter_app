import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_app/features/auth/sign_up/widgets/create_password/create_password_body.dart';
import 'package:provider/provider.dart';

class CreatePasswordPage extends StatelessWidget {
  const CreatePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
          child: ChangeNotifierProvider(
            create: (_) => SignUpProvider(),
            child: const CreatePasswordBody(),
          ),
        ),
      ),
    );
  }
}
