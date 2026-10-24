import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/Methods/gsi_controller.dart';

import '../../Widget/customized_textfield.dart';
import '../../Widget/customizedbutton.dart';

class GSI extends GetView<GSIController> {
  const GSI({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(GSIController());
    return Column(
      children: [
        CustomizedTextField(
          controller: controller.RMRInput,
          labelText: "RMR",
          lowerLabel: "0-100",
        ),
        CustomizedButton(
            onPressed: () {
              controller.getGSIResult();
            },
            hint: "Result"),
      ],
    );
  }
}
