import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../Controller/Methods/qsystem_controller.dart';
import '../../Widget/customized_expansionpanel_button.dart';
import '../../Widget/customized_textfield.dart';
import '../../Widget/customizedbutton.dart';

class QSystem extends GetView<QSystemController> {
  const QSystem({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(QSystemController());
    return Column(
      children: [
        CustomizedTextField(
          controller: controller.RQDInput,
          labelText: "RQD",
          lowerLabel: "ex: 10%",
        ),
        //Joint Set Number  ======================================================
        CustomizedExpansionPanelButton(
          hintText: "Joint Set Number (Jn)",
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                    color: Colors.white,
                    height: 400,
                    child: SingleChildScrollView(
                      child: GetBuilder<QSystemController>(
                        builder: (controller) => Column(
                          children: [
                            Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: List.generate(
                                    controller.jointSetNumberOptions.length,
                                    (i) => RadioListTile(
                                      title: Text(
                                          controller.jointSetNumberOptions[i]),
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      value:
                                          controller.jointSetNumberOptions[i],
                                      groupValue: controller
                                          .currentJointSetNumberOption,
                                      onChanged: (value) {
                                        controller
                                            .jointSetNumberRadioUpdate(value);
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

        //Joint Roughness ======================================================
        CustomizedExpansionPanelButton(
          hintText: "Joint Roughness Number (Jr)",
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                    color: Colors.white,
                    height: 400,
                    child: SingleChildScrollView(
                      child: GetBuilder<QSystemController>(
                        builder: (controller) => Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: ExpansionPanelList(
                                elevation: 0,
                                children: [
                                  //a - Joint Roughness Expansion Panel
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isJointRoughnessOpen[0],
                                    headerBuilder: (context, isExpanded) {
                                      return const Text(
                                        "a) Rock-wall contact. / b) Rock-wall contact before 10 cm of shear movement",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 0; i < 7; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .JointRoughnessOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .JointRoughnessOptions[i],
                                          groupValue: controller
                                              .currentJointRoughnessOptions,
                                          onChanged: (value) {
                                            controller
                                                .jointRoughnessRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //b - Joint Roughness Expansion Panel
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isJointRoughnessOpen[1],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "c) No rock-wall contact when sheared",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 7; i < 8; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .JointRoughnessOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .JointRoughnessOptions[i],
                                          groupValue: controller
                                              .currentJointRoughnessOptions,
                                          onChanged: (value) {
                                            controller
                                                .jointRoughnessRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),
                                ],
                                expansionCallback: (panelIndex, isExpanded) {
                                  controller.jointRoughnessExpansionStateUpdate(
                                      panelIndex, isExpanded);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ));
              },
            );
          },
        ),

        //Joint Alteration =====================================================
        CustomizedExpansionPanelButton(
          hintText: "Joint Alteration Number (Ja)",
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                    color: Colors.white,
                    height: 400,
                    child: SingleChildScrollView(
                      child: GetBuilder<QSystemController>(
                        builder: (controller) => Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: ExpansionPanelList(
                                elevation: 0,
                                children: [
                                  //a - Joint alt Expansion Panel List
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isJointAlterationExpOpen[0],
                                    headerBuilder: (context, isExpanded) {
                                      return const Text(
                                        "a) Rock-wall contact (no mineral fillings, only coatings)",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 0; i < 5; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .jointAlterationOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .jointAlterationOptions[i],
                                          groupValue: controller
                                              .currentJointAlterationOption,
                                          onChanged: (value) {
                                            controller
                                                .jointAlterationRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //b - Joint alt Expansion Panel List
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isJointAlterationExpOpen[1],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "b) Rock-wall contact before 10 cm shear (thin mineral fillings)",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 5; i < 9; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .jointAlterationOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .jointAlterationOptions[i],
                                          groupValue: controller
                                              .currentJointAlterationOption,
                                          onChanged: (value) {
                                            controller
                                                .jointAlterationRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //c - Joint alt  Expansion Panel List
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isJointAlterationExpOpen[2],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "c) No rock-wall contact when sheared (thick mineral fillings)",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 9; i < 15; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .jointAlterationOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .jointAlterationOptions[i],
                                          groupValue: controller
                                              .currentJointAlterationOption,
                                          onChanged: (value) {
                                            controller
                                                .jointAlterationRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),
                                ],
                                expansionCallback: (panelIndex, isExpanded) {
                                  controller.jointAlterationExpUpdate(
                                      panelIndex, isExpanded);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ));
              },
            );
          },
        )

        //Joint Water Reduction ================================================
        ,
        CustomizedExpansionPanelButton(
          hintText: "Joint Water Reduction Factor (Jw)",
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                    color: Colors.white,
                    height: 400,
                    child: SingleChildScrollView(
                      child: GetBuilder<QSystemController>(
                        builder: (controller) => Column(
                          children: [
                            Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: List.generate(
                                    controller.jointWaterReductioOptions.length,
                                    (i) => RadioListTile(
                                      title: Text(controller
                                          .jointWaterReductioOptions[i]),
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      value: controller
                                          .jointWaterReductioOptions[i],
                                      groupValue: controller
                                          .currentJointWaterReductionOption,
                                      onChanged: (value) {
                                        controller
                                            .jointWaterReductionRadioUpdate(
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

        //Joint stress reduction  =====================================================
        CustomizedExpansionPanelButton(
          hintText: "Stress Reduction Factor (SRF)",
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                    color: Colors.white,
                    height: 400,
                    child: SingleChildScrollView(
                      child: GetBuilder<QSystemController>(
                        builder: (controller) => Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: ExpansionPanelList(
                                elevation: 0,
                                children: [
                                  //a - stress reduction Expansion Panel List
                                  ExpansionPanel(
                                    canTapOnHeader: true,
                                    backgroundColor: Colors.white,
                                    isExpanded:
                                        controller.isStressReductionExpOpen[0],
                                    headerBuilder: (context, isExpanded) {
                                      return const Text(
                                        "a) Weak zones intersecting the underground opening, which may cause loosening of rock mass",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 0; i <= 4; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .stressReductionOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .stressReductionOptions[i],
                                          groupValue: controller
                                              .currentStressReductionOption,
                                          onChanged: (value) {
                                            controller
                                                .stressReductionRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //b - stress reduction Expansion Panel
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isStressReductionExpOpen[1],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "b) Competent, mainly massive rock, stress problems",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 5; i <= 10; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .stressReductionOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .stressReductionOptions[i],
                                          groupValue: controller
                                              .currentStressReductionOption,
                                          onChanged: (value) {
                                            controller
                                                .stressReductionRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //c - stress reduction Expansion Panel
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isStressReductionExpOpen[2],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "c) Squeezing rock: plastic deformation in incompetent rock under the influence of high pressure",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 11; i <= 12; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .stressReductionOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .stressReductionOptions[i],
                                          groupValue: controller
                                              .currentStressReductionOption,
                                          onChanged: (value) {
                                            controller
                                                .stressReductionRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),

                                  //d - stress reduction Expansion Panel
                                  ExpansionPanel(
                                    backgroundColor: Colors.white,
                                    canTapOnHeader: true,
                                    isExpanded:
                                        controller.isStressReductionExpOpen[3],
                                    headerBuilder: (context, isExpanded) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 5),
                                        child: Text(
                                          "d) Swelling rock: chemical swelling activity depending on the presence of water",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                    body: Column(children: [
                                      for (int i = 13; i <= 14; i++)
                                        RadioListTile(
                                          title: Text(controller
                                              .stressReductionOptions[i]),
                                          controlAffinity:
                                              ListTileControlAffinity.trailing,
                                          value: controller
                                              .stressReductionOptions[i],
                                          groupValue: controller
                                              .currentStressReductionOption,
                                          onChanged: (value) {
                                            controller
                                                .stressReductionRadioUpdate(
                                                    value);
                                          },
                                        ),
                                    ]),
                                  ),
                                ],
                                expansionCallback: (panelIndex, isExpanded) {
                                  controller.stressReductionExpUpdate(
                                      panelIndex, isExpanded);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ));
              },
            );
          },
        ),
        GetBuilder<QSystemController>(
          builder: (controller) => CustomizedButton(
              onPressed: () {
                controller.getQsystemResult();
              },
              hint: "Result"),
        )
      ],
    );
  }
}
