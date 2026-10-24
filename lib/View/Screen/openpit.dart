import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/openpitcontroller.dart';
import 'package:tst/View/Screen/Methods/gsi.dart';
import 'package:tst/View/Screen/Methods/rqd.dart';
import 'package:tst/View/Screen/Methods/smr.dart';
import 'package:tst/View/Widget/customized_textfield.dart';
import '../Widget/containerbox.dart';
import '../Widget/customizedbutton.dart';
import '../Widget/choosemethod.dart';
import 'Methods/rmr_openpit.dart';

class OpenPit extends StatelessWidget {
  const OpenPit({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OpenPitController());
    return GetBuilder<OpenPitController>(
      builder: (controller) => ContainerBox(
          child: Column(
        children: [
          const SingleChildScrollView(
              scrollDirection: Axis.horizontal, child: ChooseOpenPitMethod()),
          ContainerBox(
            padding: const EdgeInsets.all(10),
            child: controller.currentOption == controller.options[0]
                ? const RQD()
                : controller.currentOption == controller.options[1]
                    ? const RMROpenPit()
                    : controller.currentOption == controller.options[2]
                        ? const SMR()
                        : controller.currentOption == controller.options[3]
                            ? const GSI()
                            : const Center(
                                child: Text("There's a missing method"),
                              ),
          )
        ],
      )),
    );
  }
}
