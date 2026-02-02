import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/string_manager.dart';
import 'package:flutter_app/features/auth/login/pages/login_page.dart';
import 'package:flutter_app/features/auth/otp/pages/otp_page.dart';
import 'package:flutter_app/features/auth/sign_up/pages/create_password_page.dart';
import 'package:flutter_app/features/auth/sign_up/pages/sign_up_page.dart';
import 'package:flutter_app/features/home/pages/home_page.dart';
import 'package:flutter_app/features/profile/pages/profile_page.dart';

class Routes {
  static const String loginRoute = '/login';
  static const String signUpRoute = '/signUp';
  static const String createPasswordRote = '/createPassword';
  static const String otpRoute = '/otp';
  static const String profileRoute = '/profile';
  static const String homeRoute = '/home';
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => LoginPage());

      case Routes.signUpRoute:
        return MaterialPageRoute(builder: (_) => SignUpPage());

      case Routes.createPasswordRote:
        return MaterialPageRoute(builder: (_) => CreatePasswordPage());

      case Routes.otpRoute:
        final args = routeSettings.arguments as bool;
        return MaterialPageRoute(builder: (_) => OtpPage(isFromLogin: args));

      case Routes.profileRoute:
        return MaterialPageRoute(builder: (_) => ProfilePage());

      case Routes.homeRoute:
        return MaterialPageRoute(builder: (_) => HomePage());

      default:
        return undefinedRoute();
    }
  }

  static Route<dynamic> undefinedRoute() {
    return MaterialPageRoute(
      builder: (_) =>
          Scaffold(appBar: AppBar(title: const Text(AppString.pageNotFound))),
    );
  }
}
