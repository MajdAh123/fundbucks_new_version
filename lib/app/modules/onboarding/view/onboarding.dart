import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/widgets/FullLogo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/onboarding_controller.dart';

class OnboardingPage extends GetView<OnboardingController> {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Center(
        // child: Text('Onboarding Page'),
        child: Obx(
          () => PageView(
            reverse: true,
            controller: controller.pageController.value,
            // onPageChanged: (index) {
            //   controller.currentPage.value = index;
            //   controller.isLastPage.value = index == 2;
            // },
            children: [
              OnboardingWidget(controller: controller),
              OnboardingWidget(controller: controller, index: 2),
              OnboardingWidget(controller: controller, index: 3),
            ],
          ),
        ),
      )),
    );
  }
}

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.controller,
    this.index = 1,
  });

  final OnboardingController controller;
  final int index;
  String get title {
    switch (index) {
      case 1:
        return "Start your journey to financial success.";
      case 2:
        return "Transfer with confidence and security.";
      case 3:
        return "Watch your success multiply.";
      default:
        return "";
    }
  }

  String get description {
    switch (index) {
      case 1:
        return "Join thousands of successful investors and make your money work for you.";
      case 2:
        return "Enjoy an easy and secure transfer experience with a wide range of available payment methods.";
      case 3:
        return "Track the growth of your profits and investments with professional reports that put your financial future in your hands.";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // SizedBox(height: 50),
          FullLogo(),
          // SizedBox(height: 50),
          SizedBox(
            child: Column(
              children: [
                Image.asset(
                  "assets/images/png/onboarding/onboarding$index.png",
                  height: 320,
                ),
                SizedBox(height: 50),
                Text(
                  title.tr,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: mainColor),
                ),
                SizedBox(height: 5),
                Text(
                  description.tr,
                  style: TextStyle(fontSize: 16, color: Colors.black),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextButton(
                  onPressed: controller.navigateBasedOnLogin,
                  child: Text(
                    "Skip".tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: mainColor,
                        fontWeight: FontWeight.bold),
                  )),
              GestureDetector(
                onTap: controller.onNextPage,
                child: Image.asset(
                    "assets/images/png/onboarding/nextOnboarding$index.png"),
              ),
            ],
          )
          // G:\Medon\coding\Majd Ahmad\fundbucks-app (2)\fundbucks-app\assets\images\png\onboarding\onboarding1.png
        ],
      ),
    ));
  }
}
