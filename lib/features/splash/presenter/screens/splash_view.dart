import 'package:e_commerce/core/gen/assets.gen.dart';
import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    navigate();
  }

  void navigate() async {
    await Future.delayed(Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.signInRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        mainAxisAlignment: .spaceBetween,
        children: [
          Assets.images.splashUpCircle.image(),
          Assets.images.routeLogo.image(width: width * 0.7),
          Assets.images.splashDownCircle.image(),
        ],
      ),
    );
  }
}