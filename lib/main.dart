import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/core/routes/gen_routes.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/core/services/loading_services.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

void main() {
  configLoading();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: EasyLoading.init(builder: BotToastInit()),
      navigatorObservers: [BotToastNavigatorObserver()],
      initialRoute: AppRoutes.initRoute,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
