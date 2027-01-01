import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/core/routes/gen_routes.dart';
import 'package:e_commerce/core/theme/app_theme.dart';
import 'package:e_commerce/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/core/services/loading_services.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

void main() async {
  configLoading();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      builder: EasyLoading.init(builder: BotToastInit()),
      navigatorObservers: [BotToastNavigatorObserver()],
      initialRoute: AppRoutes.initRoute,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
