import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/features/auth/signIn/presenter/screens/sign_in_view.dart';
import 'package:e_commerce/features/auth/signUp/presenter/screens/sign_up_view.dart';
import 'package:e_commerce/features/splash/presenter/screens/splash_view.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.initRoute:
      return MaterialPageRoute(
        builder: (context) => SplashView(),
        settings: settings,
      );
    case AppRoutes.signInRoute:
      return MaterialPageRoute(
        builder: (context) => SignInView(),
        settings: settings,
      );
    case AppRoutes.signUpRoute:
      return MaterialPageRoute(
        builder: (context) => SignUpView(),
        settings: settings,
      );
    default:
      return MaterialPageRoute(
        builder: (context) => SplashView(),
        settings: settings,
      );
  }
}
