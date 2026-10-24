import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tst/Core/MiddleWare/middleware.dart';
import 'package:tst/View/Screen/onboarding.dart';
import 'package:tst/View/Screen/result.dart';
import 'View/Screen/home.dart';

SharedPreferences? sharedPref;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPref = await SharedPreferences.getInstance();
  runApp(const MyApp());
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(
            name: "/",
            page: () => const OnBoarding(),
            middlewares: [Middleware()]),
        GetPage(name: "/home", page: () => const Home())
      ],
    );
  }
}
