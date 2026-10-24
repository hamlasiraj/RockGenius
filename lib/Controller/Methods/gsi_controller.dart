import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/View/Screen/result.dart';

class GSIController extends GetxController {
  late TextEditingController RMRInput = TextEditingController();

  getGSIResult() {
    double finalGSIResult = double.parse(RMRInput.text) - 5;

    // Recommendations

    late String rec;
    if (finalGSIResult < 20) {
      rec = "- Very bad rock";
    } else if (finalGSIResult >= 21 && finalGSIResult < 41) {
      rec = "- Bad rock";
    } else if (finalGSIResult >= 41 && finalGSIResult < 56) {
      rec = "- Fair rock";
    } else if (finalGSIResult >= 56 && finalGSIResult < 76) {
      rec = "- Good rock";
    } else if (finalGSIResult >= 76) {
      rec = "- Very good rock";
    }

    Get.to(ResultScreen(
        result: double.parse(finalGSIResult.toStringAsFixed(0)), rec: rec));
  }

  @override
  void onInit() {
    RMRInput = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    RMRInput.dispose();
    super.dispose();
  }
}
