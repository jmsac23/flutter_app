import 'package:flutter/material.dart';
import 'package:flutter_app/app.dart';
import 'package:flutter_app/core/constants/app_constant.dart';
import 'package:flutter_app/features/auth/login/data/login_api_service.dart';
import 'package:flutter_app/features/auth/login/provider/login_provider.dart';
import 'package:flutter_app/features/home/data/home_api_service.dart';
import 'package:flutter_app/features/home/providers/home_provider.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              LoginProvider(LoginApiService(apiKey: AppConstant.reqresApi)),
        ),

        ChangeNotifierProvider(create: (_) => HomeProvider(HomeApiService())),

        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
