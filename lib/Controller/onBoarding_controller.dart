import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Core/Data/onboradingdata.dart';
import 'package:tst/View/Screen/home.dart';
import 'package:tst/main.dart';

class OnBoardingController extends GetxController {
  late PageController pageController;
  int currentPage = 0;

  next() {
    currentPage++;

    if (currentPage > onBoardingData.length - 1) {
      sharedPref!.setString("id", "1");
      Get.off(const Home());
    } else {
      pageController.animateToPage(currentPage,
          duration: const Duration(milliseconds: 500), curve: Curves.easeOut);
    }
  }

  onPageChanged(val) {
    currentPage = val;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
