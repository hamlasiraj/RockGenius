import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/undergroundcontroller.dart';
import 'package:tst/Core/Constant/colors.dart';
import 'package:tst/View/Widget/customized_radio.dart';
import '../../Controller/openpitcontroller.dart';

class ChooseOpenPitMethod extends StatelessWidget {
  const ChooseOpenPitMethod({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OpenPitController());
    return GetBuilder<OpenPitController>(
      builder: (controller) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            //RDQ method================================
            CustomizedRadio(
                data: controller.options[0],
                groupValue: controller.currentOption,
                value: controller.options[0],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),

            //RMR method====================================
            CustomizedRadio(
                data: controller.options[1],
                groupValue: controller.currentOption,
                value: controller.options[1],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),

            //SMR method================================
            CustomizedRadio(
                data: controller.options[2],
                groupValue: controller.currentOption,
                value: controller.options[2],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),

            //GSI method====================================
            CustomizedRadio(
                data: controller.options[3],
                groupValue: controller.currentOption,
                value: controller.options[3],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),
          ],
        ),
      ),
    );
  }
}

class ChooseUndergroundMethod extends StatelessWidget {
  const ChooseUndergroundMethod({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(UndergroundController());
    return GetBuilder<UndergroundController>(
      builder: (controller) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            //RDQ method================================
            CustomizedRadio(
                data: controller.options[0],
                groupValue: controller.currentOption,
                value: controller.options[0],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),

            //RMR method====================================
            CustomizedRadio(
                data: controller.options[1],
                groupValue: controller.currentOption,
                value: controller.options[1],
                onChanged: (value) {
                  controller.radioUpdate(value);
                }),

            //Q system method================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(children: [
                Radio(
                  visualDensity: const VisualDensity(
                      horizontal: VisualDensity.minimumDensity),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  activeColor: AppColor.primaryColor,
                  value: controller.options[2],
                  onChanged: (value) {
                    controller.radioUpdate(value);
                  },
                  groupValue: controller.currentOption,
                ),
                const SizedBox(width: 3),
                Row(
                  children: [
                    Text(controller.options[2]),
                    const Text(
                      "system",
                      style: TextStyle(fontSize: 8),
                    )
                  ],
                ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
