import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../View/Widget/customizedbutton.dart';
import '../Core/Constant/colors.dart';

class OpenPitController extends GetxController {
  //Method ratio handler
  List<String> options = ["RQD", "RMR", "SMR", "GSI"];
  late String currentOption = options[0];

  radioUpdate(value) {
    currentOption = value;
    update();
  }
}
