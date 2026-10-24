import 'package:flutter/src/widgets/navigator.dart';
import 'package:get/get.dart';
import 'package:tst/View/Screen/home.dart';
import 'package:tst/main.dart';

class Middleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (sharedPref!.getString("id") != null) {
      return const RouteSettings(name: "/home");
    }
  }
}
