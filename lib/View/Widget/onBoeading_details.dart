import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tst/Controller/onBoarding_controller.dart';

import '../../Core/Constant/colors.dart';
import '../../Core/Data/onboradingdata.dart';

class OnBoardingDetails extends GetView<OnBoardingController> {
  const OnBoardingDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: PageView.builder(
        controller: controller.pageController,
        onPageChanged: (val) {
          controller.onPageChanged(val);
        },
        itemCount: onBoardingData.length,
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Image.asset(
                onBoardingData[i].img,
                height: 250,
              ),
              const SizedBox(height: 20),
              Text(
                textAlign: TextAlign.center,
                onBoardingData[i].title,
                style:
                    const TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 5),
              Text(
                textAlign: TextAlign.center,
                onBoardingData[i].body,
                style: const TextStyle(fontSize: 15, color: AppColor.grey),
              )
            ],
          ),
        ),
      ),
    );
  }
}
