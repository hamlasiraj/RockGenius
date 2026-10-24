import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/onBoarding_controller.dart';

import '../../Core/Constant/colors.dart';
import '../../Core/Data/onboradingdata.dart';
import 'customizedbutton.dart';

class CustomizedOnBoardingDot extends StatelessWidget {
  const CustomizedOnBoardingDot({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingController>(
      builder: (controller) => Expanded(
        flex: 1,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                  onBoardingData.length,
                  (i) => AnimatedContainer(
                      margin: const EdgeInsets.only(right: 5),
                      height: 5,
                      width: controller.currentPage == i ? 15 : 5,
                      duration: const Duration(milliseconds: 500),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColor.primaryColor,
                      )),
                ),
              ],
            ),
            const SizedBox(height: 30),
            CustomizedButton(
                onPressed: () {
                  controller.next();
                },
                hint: "Next"),
            const SizedBox(height: 80)
          ],
        ),
      ),
    );
  }
}
