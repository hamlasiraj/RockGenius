import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UndergroundController extends GetxController {
  //Methods ratio handler

  List<String> options = ["RQD", "RMR", "Q"];
  late String currentOption = options[0];

  radioUpdate(value) {
    currentOption = value;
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
  List<bool> isOpen = [false, false, false];

  openCloseUpdate(panelIndex, isExpanded) {
    isOpen[panelIndex] = isExpanded;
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

  //Joint Alteration Expansion Panel
  bool isJointWaterRedOpen = false;

  jointWaterReductionExpUpdate(isExpanded) {
    isJointWaterRedOpen = isExpanded;
    update();
  }
}
