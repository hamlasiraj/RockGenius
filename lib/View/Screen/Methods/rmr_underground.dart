import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:tst/Controller/Methods/rmr_underground_controller.dart';
import 'package:tst/View/Screen/result.dart';
import 'package:tst/View/Widget/customizedbutton.dart';

import '../../../Controller/Methods/rmr_openpit_controller.dart';
import '../../Widget/customized_expansionpanel_button.dart';
import '../../Widget/customized_textfield.dart';

class RMRUnderground extends StatelessWidget {
  const RMRUnderground({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RMRUndergroundController());
    return Column(children: [
      GetBuilder<RMRUndergroundController>(
        builder: (controller) => Row(
          children: [
            Expanded(
              child: CustomizedTextField(
                controller: controller.unconfinedCompressionInput,
                labelText: "Unconfined Compression (Rc)",
                lowerLabel: "ex: 100 MPa",
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomizedTextField(
                controller: controller.pointLoadIndexInput,
                labelText: "Point-Load Index (Is)",
                lowerLabel: "ex: 10 MPa",
              ),
            ),
          ],
        ),
      ),
      GetBuilder<RMRUndergroundController>(
        builder: (controller) => CustomizedTextField(
          controller: controller.RQDInput,
          labelText: "RQD",
          lowerLabel: "ex: 10%",
        ),
      ),

      //Discontinuities Spacing
      CustomizedExpansionPanelButton(
        hintText: "Discontinuities Spacing",
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                  color: Colors.white,
                  height: 400,
                  child: SingleChildScrollView(
                    child: GetBuilder<RMRUndergroundController>(
                      builder: (controller) => Column(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: List.generate(
                                  controller
                                      .discontinuitiesSpacingOptions.length,
                                  (i) => RadioListTile(
                                    title: Text(controller
                                        .discontinuitiesSpacingOptions[i]),
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                    value: controller
                                        .discontinuitiesSpacingOptions[i],
                                    groupValue: controller
                                        .currentDiscontinuitiesSpacingOption,
                                    onChanged: (value) {
                                      controller
                                          .discontinuitiesSpacingRadioUpdate(
                                              value);
                                    },
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ));
            },
          );
        },
      ),

      //Discontinuities Conditions
      CustomizedExpansionPanelButton(
        hintText: "Discontinuities Conditions",
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                  color: Colors.white,
                  height: 400,
                  child: SingleChildScrollView(
                    child: GetBuilder<RMRUndergroundController>(
                      builder: (controller) => Column(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: List.generate(
                                  controller
                                      .discontinuitiesConditionsOptions.length,
                                  (i) => RadioListTile(
                                    title: Text(controller
                                        .discontinuitiesConditionsOptions[i]),
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                    value: controller
                                        .discontinuitiesConditionsOptions[i],
                                    groupValue: controller
                                        .currentDiscontinuitiesConditionsOption,
                                    onChanged: (value) {
                                      controller
                                          .discontinuitiesConditionsRadioUpdate(
                                              value);
                                    },
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ));
            },
          );
        },
      ),

      //Ground Water
      CustomizedExpansionPanelButton(
        hintText: "Ground Water",
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                  color: Colors.white,
                  height: 400,
                  child: SingleChildScrollView(
                    child: GetBuilder<RMRUndergroundController>(
                      builder: (controller) => Column(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: List.generate(
                                  controller.groundWaterOptions.length,
                                  (i) => RadioListTile(
                                    title:
                                        Text(controller.groundWaterOptions[i]),
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                    value: controller.groundWaterOptions[i],
                                    groupValue:
                                        controller.currentGroundWaterOption,
                                    onChanged: (value) {
                                      controller.groundWaterRadioUpdate(value);
                                    },
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ));
            },
          );
        },
      ),
      GetBuilder<RMRUndergroundController>(
        builder: (controller) => CustomizedButton(
            onPressed: () {
              controller.getRMRResult();
            },
            hint: "Result"),
      )
    ]);
  }
}
