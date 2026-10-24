import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/Methods/rqd_controller.dart';

import '../../Widget/customized_textfield.dart';
import '../../Widget/customizedbutton.dart';

class RQD extends GetView<RQDController> {
  const RQD({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RQDController());
    return Column(
      children: [
        CustomizedTextField(
          controller: controller.RQDInput,
          labelText: "Rock Quality Designation",
          lowerLabel: "ex: 10%",
        ),
        CustomizedButton(
            onPressed: () {
              controller.getRQDResult();
            },
            hint: "Result"),
      ],
    );
  }
}
