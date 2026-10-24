import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:collection/collection.dart';
import 'package:tst/Controller/homecontroller.dart';
import 'package:tst/View/Screen/result.dart';

class RMRUndergroundController extends GetxController {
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
      rec = "- Description: Very poor rock\n"
          "- Excavation: Multiple drifts 0.5-1.5m advance in top heading. Install support concurrently with excavation. Shotcrete as soon as possible after blasting\n"
          "- Rock bolts: Systematic bolts 5-6m long, spaced 1-1.5m in crown and walls with wire mesh. Bolt invert\n"
          "- Shotcrete: 150-200mm in crown, 150mm in sides and 50mm on face\n"
          "- Steel sets: Medium to heavy ribs spaced 0.75m with steel lagging and forepoling if required. Close invert";
    } else if (RMRresult >= 21 && RMRresult < 41) {
      rec = "- Description: Poor rock\n"
          "- Excavation: Top heading and bench 1-1.5m advance in top heading. Install support concurrently with excavation. 10 from face\n"
          "- Rock bolts: Systematic bolts 4-5m long, spaced 1-1.5m in crown and walls with wire mesh\n"
          "- Shotcrete: 100-150mm in crown and 100mm in sides\n"
          "- Steel sets: Light to medium ribs spaced 1.5m where required";
    } else if (RMRresult >= 41 && RMRresult < 61) {
      rec = "- Description: Fair rock\n"
          "- Excavation: Top heading and bench 1.5-3m advance in top heading. Commence support after each blast. Complete support 10m from face\n"
          "- Rock bolts: Systematic bolts 4m long, spaced 1.5-2m in crown and walls with wire mesh in crown\n"
          "- Shotcrete: 50-100mm in crown and 30mm in sides";
    } else if (RMRresult >= 61 && RMRresult < 81) {
      rec = "- Description: Good rock\n"
          "- Excavation: Full face, 1-1.5m advance. Complete support 20m from face\n"
          "- Rock bolts: Locally, bolts in crown 3m long, spaced 2.5m with occasional wire mesh\n"
          "- Shotcrete: 50mm in crown where required";
    } else if (RMRresult >= 81) {
      rec = "- Description: Very good rock\n"
          "- Excavation: Full face, 3m advance\n"
          "- Support: Generally no support required except spot bolting";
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
