import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/onBoarding_controller.dart';
import 'package:tst/View/Widget/cutomized_onboarding_dot.dart';
import 'package:tst/View/Widget/onBoeading_details.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingController());
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [OnBoardingDetails(), CustomizedOnBoardingDot()],
        ),
      ),
    );
  }
}
