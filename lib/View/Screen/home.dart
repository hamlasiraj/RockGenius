import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controller/homecontroller.dart';
import '../../Core/Constant/colors.dart';
import 'underground.dart';
import '../Widget/switchscreen.dart';
import '../../Core/Constant/allAssets.dart';
import 'openpit.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return GetBuilder<HomeController>(
      builder: (controller) => Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
                centerTitle: true,
                title: const Text(
                  "Rock Classification",
                  style: TextStyle(
                      color: AppColor.white, fontWeight: FontWeight.w500),
                ),
                leadingWidth: 55,
                backgroundColor: AppColor.primaryColor,
                leading: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Image.asset(AppImageAsset.logo)))
          ],
          body: ListView(
            padding: const EdgeInsets.all(10),
            children: [
              const SizedBox(height: 20),

              //This where we can handle the page switcher===================
              SwitchScreen(
                child1: controller.openPitSelected
                    ? Container(
                        height: 50,
                        decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: BorderRadius.circular(30)),
                        child: const Center(
                            child: Text(
                          "Open pit",
                          style: TextStyle(color: AppColor.white),
                        )))
                    : const Center(child: Text("Open pit")),
                onTap1: () {
                  controller.switchToOpenPit();
                },
                child2: controller.hotelSelected
                    ? Container(
                        height: 50,
                        decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: BorderRadius.circular(30)),
                        child: const Center(
                            child: Text(
                          "Underground",
                          style: TextStyle(color: AppColor.white),
                        )))
                    : const Center(child: Text("Underground")),
                onTap2: () {
                  controller.switchToHotel();
                },
              ),
              const SizedBox(height: 30),
              if (controller.openPitSelected == true)
                const OpenPit()
              else
                const Underground()
            ],
          ),
        ),
      ),
    );
  }
}
