import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:collection/collection.dart';
import 'package:tst/Controller/homecontroller.dart';
import 'package:tst/View/Screen/result.dart';

class RMROpenPitController extends GetxController {
  HomeController homeController = HomeController();
  late TextEditingController unconfinedCompressionInput;
  late TextEditingController pointLoadIndexInput;
  late TextEditingController RQDInput;

  //Discontinuities Spacing

  List<String> discontinuitiesSpacingOptions = [
    "> 2m",
    "0.6 - 2m",
    "200 - 600mm",
    "60 - 200mm",
    "< 60mm"
  ];
  String? currentDiscontinuitiesSpacingOption;

  discontinuitiesSpacingRadioUpdate(value) {
    currentDiscontinuitiesSpacingOption = value;
    update();
  }

  List<String> discontinuitiesConditionsOptions = [
    "- Very rough surfaces, not continuous no separation, unweathered wall rock",
    "- Slightly rough surfaces, separation < 1mm, slightly weathered walls",
    "- Slightly rough surfaces, separation < 1mm, highly weathered walls",
    "- Slickensided surfaces, of gouge < 5mm thick or separation 1-5mm continuous",
    "- Soft gouge > 5mm thick or separation > 5mm continuous"
  ];
  String? currentDiscontinuitiesConditionsOption;

  discontinuitiesConditionsRadioUpdate(value) {
    currentDiscontinuitiesConditionsOption = value;
    update();
  }

  //GroundWater

  List<String> groundWaterOptions = [
    "Completely dry",
    "Damp",
    "Wet",
    "Dripping",
    "Flowing"
  ];
  String? currentGroundWaterOption;

  groundWaterRadioUpdate(value) {
    currentGroundWaterOption = value;
    update();
  }

  final List<double> RMRmatrix = [];
  getRMRResult() async {
    //Unconfined Compression ===================================================

    if (unconfinedCompressionInput.text.isEmpty) {
      RMRmatrix.add(0);
    } else if (int.parse(unconfinedCompressionInput.text) > 250) {
      RMRmatrix.add(15);
    } else if (int.parse(unconfinedCompressionInput.text) > 100 &&
        int.parse(unconfinedCompressionInput.text) <= 250) {
      RMRmatrix.add(12);
    } else if (int.parse(unconfinedCompressionInput.text) > 50 &&
        int.parse(unconfinedCompressionInput.text) <= 100) {
      RMRmatrix.add(7);
    } else if (int.parse(unconfinedCompressionInput.text) > 25 &&
        int.parse(unconfinedCompressionInput.text) <= 50) {
      RMRmatrix.add(4);
    } else if (int.parse(unconfinedCompressionInput.text) > 5 &&
        int.parse(unconfinedCompressionInput.text) <= 25) {
      RMRmatrix.add(2);
    } else if (int.parse(unconfinedCompressionInput.text) > 1 &&
        int.parse(unconfinedCompressionInput.text) <= 5) {
      RMRmatrix.add(1);
    }

    //Point-Load Index =========================================================
    if (pointLoadIndexInput.text.isEmpty) {
      RMRmatrix.add(0);
    } else if (int.parse(pointLoadIndexInput.text) > 10) {
      RMRmatrix.add(15);
    } else if (int.parse(pointLoadIndexInput.text) > 4 &&
        int.parse(pointLoadIndexInput.text) <= 10) {
      RMRmatrix.add(12);
    } else if (int.parse(pointLoadIndexInput.text) > 2 &&
        int.parse(pointLoadIndexInput.text) <= 4) {
      RMRmatrix.add(7);
    } else if (int.parse(pointLoadIndexInput.text) > 1 &&
        int.parse(pointLoadIndexInput.text) <= 2) {
      RMRmatrix.add(4);
    }

    //RDQ ======================================================================
    if (int.parse(RQDInput.text) > 90) {
      RMRmatrix.add(20);
    } else if (int.parse(RQDInput.text) > 75 &&
        int.parse(RQDInput.text) <= 90) {
      RMRmatrix.add(17);
    } else if (int.parse(RQDInput.text) > 50 &&
        int.parse(RQDInput.text) <= 75) {
      RMRmatrix.add(13);
    } else if (int.parse(RQDInput.text) > 25 &&
        int.parse(RQDInput.text) <= 50) {
      RMRmatrix.add(8);
    } else if (int.parse(RQDInput.text) < 25) {
      RMRmatrix.add(3);
    }

    //Discontinuities Spacing ==================================================
    if (currentDiscontinuitiesSpacingOption ==
        discontinuitiesSpacingOptions[0]) {
      RMRmatrix.add(20);
    } else if (currentDiscontinuitiesSpacingOption ==
        discontinuitiesSpacingOptions[1]) {
      RMRmatrix.add(15);
    } else if (currentDiscontinuitiesSpacingOption ==
        discontinuitiesSpacingOptions[2]) {
      RMRmatrix.add(10);
    } else if (currentDiscontinuitiesSpacingOption ==
        discontinuitiesSpacingOptions[3]) {
      RMRmatrix.add(8);
    } else if (currentDiscontinuitiesSpacingOption ==
        discontinuitiesSpacingOptions[4]) {
      RMRmatrix.add(5);
    }

    //Discontinuities Conditions ===============================================
    if (currentDiscontinuitiesConditionsOption ==
        discontinuitiesConditionsOptions[0]) {
      RMRmatrix.add(30);
    } else if (currentDiscontinuitiesConditionsOption ==
        discontinuitiesConditionsOptions[1]) {
      RMRmatrix.add(25);
    } else if (currentDiscontinuitiesConditionsOption ==
        discontinuitiesConditionsOptions[2]) {
      RMRmatrix.add(20);
    } else if (currentDiscontinuitiesConditionsOption ==
        discontinuitiesConditionsOptions[3]) {
      RMRmatrix.add(10);
    } else if (currentDiscontinuitiesConditionsOption ==
        discontinuitiesConditionsOptions[4]) {
      RMRmatrix.add(0);
    }

    //Ground Water =============================================================
    if (currentGroundWaterOption == groundWaterOptions[0]) {
      RMRmatrix.add(15);
    } else if (currentGroundWaterOption == groundWaterOptions[1]) {
      RMRmatrix.add(10);
    } else if (currentGroundWaterOption == groundWaterOptions[2]) {
      RMRmatrix.add(7);
    } else if (currentGroundWaterOption == groundWaterOptions[3]) {
      RMRmatrix.add(4);
    } else if (currentGroundWaterOption == groundWaterOptions[4]) {
      RMRmatrix.add(0);
    }

    double RMRresult = RMRmatrix.sum;

    // Recommendation ==========================
    late String rec;

    if (RMRresult < 21) {
      rec = "- Massif class: E\n"
          "- Description: Very poor rock\n"
          "- Massif cohesion (kPa): <100\n"
          "- Massif friction angle: <15°";
    } else if (RMRresult >= 21 && RMRresult < 41) {
      rec = "- Massif class: D\n"
          "- Description: Poor rock\n"
          "- Massif cohesion (kPa): 100 - 200\n"
          "- Massif friction angle: 15° - 25°";
    } else if (RMRresult >= 41 && RMRresult < 61) {
      rec = "- Massif class: C\n"
          "- Description: Fair rock\n"
          "- Massif cohesion (kPa): 200 - 300\n"
          "- Massif friction angle: 25° - 35°\n";
    } else if (RMRresult >= 61 && RMRresult < 81) {
      rec = "- Massif class: B\n"
          "- Description: Good rock\n"
          "- Massif cohesion (kPa): 300 - 400\n"
          "- Massif friction angle: 35° - 45°\n";
    } else if (RMRresult >= 81) {
      rec = "- Massif class: A\n"
          "- Description: Very good rock\n"
          "- Massif cohesion (kPa): >400\n"
          "- Massif friction angle: >45°";
    }

    await Get.to(() => ResultScreen(
        result: double.parse(RMRresult.toStringAsFixed(0)), rec: rec));
    RMRmatrix.clear();
  }

  @override
  void onInit() {
    unconfinedCompressionInput = TextEditingController();
    pointLoadIndexInput = TextEditingController();
    RQDInput = TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
    unconfinedCompressionInput.dispose();
    pointLoadIndexInput.dispose();
    RQDInput.dispose();
    super.dispose();
  }
}
