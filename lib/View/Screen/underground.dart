import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tst/Core/Constant/colors.dart';
import 'package:tst/View/Screen/Methods/qsystem_screen.dart';
import 'package:tst/View/Screen/Methods/rmr_underground.dart';
import 'package:tst/View/Screen/Methods/rqd.dart';
import 'package:tst/View/Widget/choosemethod.dart';
import '../Widget/containerbox.dart';
import '../../Controller/undergroundcontroller.dart';
import '../Widget/customizedbutton.dart';
import 'Methods/rmr_openpit.dart';

class Underground extends StatelessWidget {
  const Underground({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(UndergroundController());
    return GetBuilder<UndergroundController>(
      builder: (controller) => ContainerBox(
        child: Column(
          children: [
            const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ChooseUndergroundMethod()),
            ContainerBox(
                padding: const EdgeInsets.all(10),
                child: controller.currentOption == controller.options[0]
                    ? const RQD()
                    : controller.currentOption == controller.options[1]
                        ? const RMRUnderground()
                        : controller.currentOption == controller.options[2]
                            ? const QSystem()
                            : const Center(
                                child: Text("There's a missing method")))
          ],
        ),
      ),
    );
  }
}
