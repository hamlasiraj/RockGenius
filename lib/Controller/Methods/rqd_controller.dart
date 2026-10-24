import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/View/Screen/result.dart';

class RQDController extends GetxController {
  late TextEditingController RQDInput = TextEditingController();

  getRQDResult() {
    late String rec;
    double finalRDQ = double.parse(RQDInput.text);

    if (finalRDQ < 25) {
      rec = "- Very poor rock";
    } else if (finalRDQ >= 25 && finalRDQ < 50) {
      rec = "- Poor rock";
    } else if (finalRDQ >= 50 && finalRDQ < 75) {
      rec = "- Fair rock";
    } else if (finalRDQ >= 75 && finalRDQ < 90) {
      rec = "- Good rock";
    } else if (finalRDQ >= 90) {
      rec = "- Excellent rock";
    }

    Get.to(ResultScreen(
      result: double.parse(finalRDQ.toStringAsFixed(0)),
      rec: rec,
    ));
  }

  @override
  void onInit() {
    RQDInput = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    RQDInput.dispose();
    super.dispose();
  }
}
