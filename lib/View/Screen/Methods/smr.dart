import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/Methods/smr_controller.dart';

import '../../Widget/customized_dropdownbutton.dart';
import '../../Widget/customized_textfield.dart';
import '../../Widget/customizedbutton.dart';

class SMR extends GetView<SMRController> {
  const SMR({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SMRController());
    return Column(
      children: [
        CustomizedTextField(
          controller: controller.RMRInput,
          labelText: "RMR",
          lowerLabel: "0-100",
        ),
        CustomizedDropDownButton(
          onChanged: (val) {
            controller.updateFailureModeValue(val);
          },
          hint: "Failure Mode",
          items: controller.failureModeList
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ))
              .toList(),
        ),
        Row(
          children: [
            Expanded(
                child: CustomizedTextField(
              controller: controller.discontinuitiesStrikeInput,
              labelText: "Discontinuity Dip Direction",
              lowerLabel: "Degree°",
            )),
            const SizedBox(width: 10),
            Expanded(
                child: CustomizedTextField(
              controller: controller.slopeStrikeInput,
              labelText: "Slope Dip Direction",
              lowerLabel: "",
            ))
          ],
        ),
        Row(
          children: [
            Expanded(
                child: CustomizedTextField(
              controller: controller.discontinuitiesDipInput,
              labelText: "Discontinuity Dip",
              lowerLabel: "Degree°",
            )),
            const SizedBox(width: 10),
            Expanded(
                child: CustomizedTextField(
              controller: controller.slopeDipInput,
              labelText: "Slope Dip",
              lowerLabel: "",
            ))
          ],
        ),
        CustomizedDropDownButton(
          hint: "Excavation Method",
          onChanged: (val) {
            controller.updateExcavationMethodsValue(val);
          },
          items: controller.excavationMethodsList
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ))
              .toList(),
        ),
        CustomizedButton(
            onPressed: () {
              controller.getSMRResult();
            },
            hint: "Result"),
      ],
    );
  }
}
