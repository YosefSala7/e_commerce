import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/features/splash/presenter/screens/splash_view.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.initRoute:
      return MaterialPageRoute(builder: (context) => SplashView());
    default:
      return MaterialPageRoute(builder: (context) => SplashView());
  }
}
