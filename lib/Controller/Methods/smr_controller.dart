import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/View/Screen/result.dart';

class SMRController extends GetxController {
  TextEditingController RMRInput = TextEditingController();
  TextEditingController discontinuitiesStrikeInput = TextEditingController();
  TextEditingController slopeStrikeInput = TextEditingController();
  TextEditingController discontinuitiesDipInput = TextEditingController();
  TextEditingController slopeDipInput = TextEditingController();

  List failureModeList = ["Planar", "Toppling"];
  List excavationMethodsList = [
    "Natural Slope",
    "Presplitting",
    "Smooth Blasting",
    "Blasting or Mechanical",
    "Deficient Blasting"
  ];

  String? currentFailureMode;
  String? currentExcavationMethods;

  updateFailureModeValue(value) {
    currentFailureMode = value;
  }

  updateExcavationMethodsValue(value) {
    currentExcavationMethods = value;
  }

  final List<double> SMRList = [];
  getSMRResult() async {
    //F1
    if (currentFailureMode == failureModeList[0]) {
      double calculateStike = double.parse(discontinuitiesStrikeInput.text) -
          double.parse(slopeStrikeInput.text);
      double finalStrike = calculateStike.abs();
      if (finalStrike > 30) {
        SMRList.add(0.15);
      } else if (finalStrike > 20 && finalStrike <= 30) {
        SMRList.add(0.4);
      } else if (finalStrike > 10 && finalStrike <= 20) {
        SMRList.add(0.7);
      } else if (finalStrike > 5 && finalStrike <= 10) {
        SMRList.add(0.85);
      } else if (finalStrike < 5) {
        SMRList.add(1);
      }
    } else if (currentFailureMode == failureModeList[1]) {
      double calculateStike = double.parse(discontinuitiesStrikeInput.text) -
          double.parse(slopeStrikeInput.text) -
          180;
      double finalStrike = calculateStike.abs();
      if (finalStrike > 30) {
        SMRList.add(0.15);
      } else if (finalStrike > 20 && finalStrike <= 30) {
        SMRList.add(0.4);
      } else if (finalStrike > 10 && finalStrike <= 20) {
        SMRList.add(0.7);
      } else if (finalStrike > 5 && finalStrike <= 10) {
        SMRList.add(0.85);
      } else if (finalStrike < 5) {
        SMRList.add(1);
      }
    }

    //F2
    if (currentFailureMode == failureModeList[0]) {
      if (int.parse(discontinuitiesDipInput.text) < 20) {
        SMRList.add(0.15);
      } else if (int.parse(discontinuitiesDipInput.text) >= 20 &&
          int.parse(discontinuitiesDipInput.text) < 30) {
        SMRList.add(0.4);
      } else if (int.parse(discontinuitiesDipInput.text) >= 30 &&
          int.parse(discontinuitiesDipInput.text) < 35) {
        SMRList.add(0.7);
      } else if (int.parse(discontinuitiesDipInput.text) >= 35 &&
          int.parse(discontinuitiesDipInput.text) < 45) {
        SMRList.add(0.85);
      } else if (int.parse(discontinuitiesDipInput.text) >= 45) {
        SMRList.add(1);
      }
    } else if (currentFailureMode == failureModeList[1]) {
      SMRList.add(1);
    }

    //F3
    if (currentFailureMode == failureModeList[0]) {
      double finalDip = double.parse(discontinuitiesDipInput.text) -
          double.parse(slopeDipInput.text);

      if (finalDip > 10) {
        SMRList.add(0);
      } else if (finalDip <= 10 && finalDip > 0) {
        SMRList.add(-6);
      } else if (finalDip == 0) {
        SMRList.add(-25);
      } else if (finalDip < 0 && finalDip >= -10) {
        SMRList.add(-50);
      } else if (finalDip < -10) {
        SMRList.add(-60);
      }
    } else if (currentFailureMode == failureModeList[1]) {
      double finalDip = double.parse(discontinuitiesDipInput.text) +
          double.parse(slopeDipInput.text);

      if (finalDip < 110) {
        SMRList.add(0);
      } else if (finalDip >= 110 && finalDip < 120) {
        SMRList.add(-6);
      } else if (finalDip > 120) {
        SMRList.add(-25);
      }
    }

    //F4
    if (currentExcavationMethods == excavationMethodsList[0]) {
      SMRList.add(15);
    } else if (currentExcavationMethods == excavationMethodsList[1]) {
      SMRList.add(10);
    } else if (currentExcavationMethods == excavationMethodsList[2]) {
      SMRList.add(8);
    } else if (currentExcavationMethods == excavationMethodsList[3]) {
      SMRList.add(0);
    } else if (currentExcavationMethods == excavationMethodsList[4]) {
      SMRList.add(-8);
    }

    double finalSMRResult = double.parse(RMRInput.text) +
        (SMRList[0] * SMRList[1] * SMRList[2]) +
        SMRList[3];

// recomm

    late String rec;
    if (finalSMRResult <= 20) {
      rec = "- Description: Very Bad\n"
          "- Stability: Completely unstable\n"
          "- Failures: Big planar or soil-like\n"
          "- Failure probability: 0.9";
    } else if (finalSMRResult > 20 && finalSMRResult <= 40) {
      rec = "- Description: Bad\n"
          "- Stability: Unstable\n"
          "- Failures: Planar or big wedges\n"
          "- Failure probability: 0.6";
    } else if (finalSMRResult > 40 && finalSMRResult <= 60) {
      rec = "- Description: Normal\n"
          "- Stability: Partially stable\n"
          "- Failures: Some joints or many wedges\n"
          "- Failure probability: 0.4";
    } else if (finalSMRResult > 60 && finalSMRResult <= 80) {
      rec = "- Description: Good\n"
          "- Stability: Stable\n"
          "- Failures: Some blocks\n"
          "- Failure probability: 0.2";
    } else if (finalSMRResult > 80) {
      rec = "- Description: Very Good\n"
          "- Stability: Completely stable\n"
          "- Failures: None\n"
          "- Failure probability: 0";
    }

    //
    await Get.to(ResultScreen(
      result: finalSMRResult,
      rec: rec,
    ));
    SMRList.clear();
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
