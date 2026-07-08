import 'package:fundbucks/app/data/presistent/presistent_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  // RxInt currentPage = 0.obs;
  RxBool isLastPage = false.obs;
  final presistentData = PresistentData();
  var pageController = PageController().obs;
  void onNextPage() {
    pageController.value
        .nextPage(duration: Duration(milliseconds: 600), curve: Curves.easeIn);
    if (pageController.value.page == 2) {
      // currentPage.value++;
      print(": Next Page");
      navigateBasedOnLogin();
    }
    // print(pageController.value.page);
  }

  void navigateBasedOnLogin() async {
    presistentData.writeIsFirstTime(false);
    Get.offNamedUntil(
      '/login',
      ModalRoute.withName('toNewestLogin'),
      arguments: [
        true,
      ],
    );
  }
}
