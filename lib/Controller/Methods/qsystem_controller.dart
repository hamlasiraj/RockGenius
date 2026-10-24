import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/View/Screen/result.dart';

class QSystemController extends GetxController {
  //
  late TextEditingController RQDInput;

  //Joint SetNumber ratio handler
  List<String> jointSetNumberOptions = [
    "Massive, no or few joints",
    "One joint set",
    "One joint set plus random joints",
    "Two joint sets",
    "Two joint sets plus random joints",
    "Three joint sets",
    "Three joint sets plus random joints",
    "Four or more joint sets, random heavily jointed “sugar cube”, etc",
    "Crushed rock, earth like"
  ];
  String? currentJointSetNumberOption;

  jointSetNumberRadioUpdate(value) {
    currentJointSetNumberOption = value;
    update();
  }

  //Joint Alteration ratio handler
  List<String> jointAlterationOptions = [
    "Tightly healed, hard, non-softening, impermeable filling.",
    "Unaltered joint walls, surface staining only.",
    "Slightly altered joint walls. Non-softening mineral coatings; sandy particles.",
    "Silty or sandy clay coatings, small clay fraction",
    "Softening or low friction clay mineral coatings.",
    "Sandy particles, clay-free disintegrated rock, etc.",
    "Strongly over-consolidated, non-softening, clay mineral fillings (continuous, but <5 mm thickness).",
    "Medium or low over-consolidation, softening, clay mineral fillings (continuous, but <5 mm thickness).",
    "Swelling-clay fillings, i.e., montmorillonite (continuous, but <5 mm thickness). Value of Ja depends on percent of swelling clay-size particles.",
    "Zones or bands of disintegrated or crushed rock. Strongly over-consolidated.",
    "Zones or bands of clay, disintegrated or crushed rock. Medium or low over-consolidation or softening fillings",
    "Zones or bands of clay, disintegrated or crushed rock. Swelling clay. Ja depends on percent of swelling clay-size particles.",
    "Thick continuous zones or bands of clay. Strongly over-consolidated.",
    "Thick, continuous zones or bands of clay. Medium to low over-consolidation.",
    "Thick, continuous zones or bands with clay. Swelling clay. Ja depends on percent of swelling clay-size particles."
  ];
  String? currentJointAlterationOption;

  jointAlterationRadioUpdate(value) {
    currentJointAlterationOption = value;
    update();
  }

  //Joint Alteration Expansion Panel
  List<bool> isJointAlterationExpOpen = [false, false, false];

  jointAlterationExpUpdate(panelIndex, isExpanded) {
    isJointAlterationExpOpen[panelIndex] = isExpanded;
    update();
  }

  //Joint Roughness radio handler =======================================================

  List<String> JointRoughnessOptions = [
    "Discontinuous joints",
    "Rough or irregular, undulating",
    "Smooth, undulating",
    "Slickensided, undulating",
    "Rough, irregular, planar",
    "Smooth, planar",
    "Slickensided, planar",
    "Zone containing clay minerals thick enough to prevent rock-wall contact when sheared"
  ];

  String? currentJointRoughnessOptions;

  jointRoughnessRadioUpdate(value) {
    currentJointRoughnessOptions = value;
    update();
  }

  //Joint Alteration Expansion Panel
  List<bool> isJointRoughnessOpen = [false, false];

  jointRoughnessExpansionStateUpdate(panelIndex, isExpanded) {
    isJointRoughnessOpen[panelIndex] = isExpanded;
    update();
  }

  //Joint water reduction radio handler =======================================================

  List<String> jointWaterReductioOptions = [
    "Dry excavations or minor inflow ( humid or a few drips)",
    "Medium inflow, occasional outwash of joint fillings (many drips/”rain”)",
    "Jet inflow or high pressure in competent rock with unfilled joints",
    "Large inflow or high pressure, considerable outwash of joint fillings",
    "Exceptionally high inflow or water pressure decaying with time. Causes outwash of material and perhaps cave in",
    "Exceptionally high inflow or water pressure continuing without noticeable decay. Causes outwash of material and perhaps cave in",
  ];

  String? currentJointWaterReductionOption;

  jointWaterReductionRadioUpdate(value) {
    currentJointWaterReductionOption = value;
    update();
  }

  //Joint Alteration ratio handler
  List<String> stressReductionOptions = [
    "Multiple occurrences of weak zones within a short section containing clay or chemically disintegrated, very loose surrounding rock (any depth), or long sections with incompetent (weak) rock (any depth). For squeezing, see 6L and 6M",
    "Multiple shear zones within a short section in competent clay-free rock with loose surrounding rock (any depth)",
    "Single weak zones with or without clay or chemical disintegrated rock (depth ≤ 50m)",
    "Loose, open joints, heavily jointed or “sugar cube”, etc. (any depth)",
    "Single weak zones with or without clay or chemical disintegrated rock (depth > 50m)",
    "Low stress, near surface, open joints",
    "Medium stress, favourable stress condition",
    "High stress, very tight structure. Usually favourable to stability. May also be unfavourable to stability dependent on the orientation of stresses compared to jointing/weakness planes*",
    "Moderate spalling and/or slabbing after > 1 hour in massive rock",
    "Spalling or rock burst after a few minutes in massive rock",
    "Heavy rock burst and immediate dynamic deformation in massive rock ",
    "Mild squeezing rock pressure",
    "Heavy squeezing rock pressure",
    "Mild swelling rock pressure",
    "Heavy swelling rock pressure"
  ];
  String? currentStressReductionOption;

  stressReductionRadioUpdate(value) {
    currentStressReductionOption = value;
    update();
  }

  //Joint Alteration Expansion Panel
  List<bool> isStressReductionExpOpen = [false, false, false, false];

  stressReductionExpUpdate(panelIndex, isExpanded) {
    isStressReductionExpOpen[panelIndex] = isExpanded;
    update();
  }

  final List<double> QsystemMatrix = [];
  getQsystemResult() async {
    //RDQ

    //Jn
    if (currentJointSetNumberOption == jointSetNumberOptions[0]) {
      QsystemMatrix.add(0.5);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[1]) {
      QsystemMatrix.add(2);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[2]) {
      QsystemMatrix.add(3);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[3]) {
      QsystemMatrix.add(4);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[4]) {
      QsystemMatrix.add(6);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[5]) {
      QsystemMatrix.add(9);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[6]) {
      QsystemMatrix.add(12);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[7]) {
      QsystemMatrix.add(15);
    } else if (currentJointSetNumberOption == jointSetNumberOptions[8]) {
      QsystemMatrix.add(20);
    }

    //Jr
    if (currentJointRoughnessOptions == JointRoughnessOptions[0]) {
      QsystemMatrix.add(4);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[1]) {
      QsystemMatrix.add(3);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[2]) {
      QsystemMatrix.add(2);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[3]) {
      QsystemMatrix.add(1.5);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[4]) {
      QsystemMatrix.add(1.5);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[5]) {
      QsystemMatrix.add(1);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[6]) {
      QsystemMatrix.add(0.5);
    } else if (currentJointRoughnessOptions == JointRoughnessOptions[7]) {
      QsystemMatrix.add(1);
    }

    //Ja
    if (currentJointAlterationOption == jointAlterationOptions[0]) {
      QsystemMatrix.add(0.75);
    } else if (currentJointAlterationOption == jointAlterationOptions[1]) {
      QsystemMatrix.add(1);
    } else if (currentJointAlterationOption == jointAlterationOptions[2]) {
      QsystemMatrix.add(2);
    } else if (currentJointAlterationOption == jointAlterationOptions[3]) {
      QsystemMatrix.add(3);
    } else if (currentJointAlterationOption == jointAlterationOptions[4]) {
      QsystemMatrix.add(4);
    } else if (currentJointAlterationOption == jointAlterationOptions[5]) {
      QsystemMatrix.add(4);
    } else if (currentJointAlterationOption == jointAlterationOptions[6]) {
      QsystemMatrix.add(6);
    } else if (currentJointAlterationOption == jointAlterationOptions[7]) {
      QsystemMatrix.add(8);
    } else if (currentJointAlterationOption == jointAlterationOptions[8]) {
      QsystemMatrix.add(12);
    } else if (currentJointAlterationOption == jointAlterationOptions[9]) {
      QsystemMatrix.add(6);
    } else if (currentJointAlterationOption == jointAlterationOptions[10]) {
      QsystemMatrix.add(8);
    } else if (currentJointAlterationOption == jointAlterationOptions[11]) {
      QsystemMatrix.add(12);
    } else if (currentJointAlterationOption == jointAlterationOptions[12]) {
      QsystemMatrix.add(10);
    } else if (currentJointAlterationOption == jointAlterationOptions[13]) {
      QsystemMatrix.add(13);
    } else if (currentJointAlterationOption == jointAlterationOptions[14]) {
      QsystemMatrix.add(20);
    }

    //Jw
    if (currentJointWaterReductionOption == jointWaterReductioOptions[0]) {
      QsystemMatrix.add(1);
    } else if (currentJointWaterReductionOption ==
        jointWaterReductioOptions[1]) {
      QsystemMatrix.add(0.66);
    } else if (currentJointWaterReductionOption ==
        jointWaterReductioOptions[2]) {
      QsystemMatrix.add(0.5);
    } else if (currentJointWaterReductionOption ==
        jointWaterReductioOptions[3]) {
      QsystemMatrix.add(0.33);
    } else if (currentJointWaterReductionOption ==
        jointWaterReductioOptions[4]) {
      QsystemMatrix.add(0.1);
    } else if (currentJointWaterReductionOption ==
        jointWaterReductioOptions[5]) {
      QsystemMatrix.add(0.05);
    }

    //SRF
    if (currentStressReductionOption == stressReductionOptions[0]) {
      QsystemMatrix.add(10);
    } else if (currentStressReductionOption == stressReductionOptions[1]) {
      QsystemMatrix.add(7.5);
    } else if (currentStressReductionOption == stressReductionOptions[2]) {
      QsystemMatrix.add(5);
    } else if (currentStressReductionOption == stressReductionOptions[3]) {
      QsystemMatrix.add(5);
    } else if (currentStressReductionOption == stressReductionOptions[4]) {
      QsystemMatrix.add(2.5);
    } else if (currentStressReductionOption == stressReductionOptions[5]) {
      QsystemMatrix.add(2.5);
    } else if (currentStressReductionOption == stressReductionOptions[6]) {
      QsystemMatrix.add(2);
    } else if (currentStressReductionOption == stressReductionOptions[7]) {
      QsystemMatrix.add(5);
    } else if (currentStressReductionOption == stressReductionOptions[8]) {
      QsystemMatrix.add(50);
    } else if (currentStressReductionOption == stressReductionOptions[9]) {
      QsystemMatrix.add(200);
    } else if (currentStressReductionOption == stressReductionOptions[10]) {
      QsystemMatrix.add(400);
    } else if (currentStressReductionOption == stressReductionOptions[11]) {
      QsystemMatrix.add(10);
    } else if (currentStressReductionOption == stressReductionOptions[12]) {
      QsystemMatrix.add(20);
    } else if (currentStressReductionOption == stressReductionOptions[13]) {
      QsystemMatrix.add(10);
    } else if (currentStressReductionOption == stressReductionOptions[14]) {
      QsystemMatrix.add(15);
    }

    double finalQsysResult =
        (double.parse(RQDInput.text) * QsystemMatrix[1] * QsystemMatrix[3]) /
            (QsystemMatrix[0] * QsystemMatrix[2] * QsystemMatrix[4]);
    late String rec;

    if (finalQsysResult < 0.01) {
      rec = "- Exceptionally poor massif";
    } else if (finalQsysResult >= 0.01 && finalQsysResult < 0.1) {
      rec = "- Extremely poor massif";
    } else if (finalQsysResult >= 0.1 && finalQsysResult < 1) {
      rec = "- Very poor massif";
    } else if (finalQsysResult >= 1 && finalQsysResult < 4) {
      rec = "- Poor massif";
    } else if (finalQsysResult >= 4 && finalQsysResult < 10) {
      rec = "- Fair massif";
    } else if (finalQsysResult >= 10 && finalQsysResult < 40) {
      rec = "- Good massif";
    } else if (finalQsysResult >= 40 && finalQsysResult < 100) {
      rec = "- Very Good massif";
    } else if (finalQsysResult >= 100 && finalQsysResult < 400) {
      rec = "- Extremely good massif";
    } else if (finalQsysResult >= 400) {
      rec = "- Exceptionally good massif";
    }

    await Get.to(ResultScreen(
        result: double.parse(finalQsysResult.toStringAsFixed(2)), rec: rec));
    QsystemMatrix.clear();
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
