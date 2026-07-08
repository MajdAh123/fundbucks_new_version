import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/home/views/account_page_view.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/animate_image_operations.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import 'contact_page_view.dart';

class OperationPageView extends GetView<OperationController> {
  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      header: ClassicHeader(
        dragText: 'pull_to_refresh'.tr,
        armedText: 'release_ready'.tr,
        messageText: 'last_updated_at'.tr,
        readyText: 'refreshing'.tr,
      ),
      footer: MyFooter(
        triggerOffset: 1,
        clamping: false,
      ),
      onRefresh: () {
        // controller.contact_us_controller.clearAllForms();
        // controller.contact_us_controller.getAllTickets();
        controller.clearAllForms();
        controller.getOperations();
        controller.getPortfolios();
      },
      onLoad: () async {},
      child: SingleChildScrollView(
        controller: controller.scrollController,
        child: Obx(
          () => Stack(
            children: [
              Container(
                height: controller.getCurrentIndex() == 0 ? 160.h :controller.getCurrentIndex() != 2?190: 230.h,
                decoration: BoxDecoration(
                  color: ThemeController.to.getIsDarkMode
                      ? mainColorDarkTheme
                      : mainColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30.r),
                    bottomRight: Radius.circular(30.r),
                  ),
                ),
              ),
              controller.getCurrentIndex() == 5
                  ? SizedBox()
                  : PageHeaderWidget(
                    
                      title: controller.getCurrentIndex() == 0
                          ? 'requests'.tr
                          : controller.getCurrentIndex() == 1?"deposit".tr:controller.getCurrentIndex() == 2?"withdraw".tr:"transfer".tr,
                      leading: Obx(
                        () => controller.getCurrentIndex() == 0
                            ? SizedBox(width: 65.w)
                            : Row(
                                children: [
                                  Container(
                                    height: 22.h,
                                    width: 22.w,
                                    decoration: BoxDecoration(
                                      color: ThemeController.to.getIsDarkMode
                                          ? containerColorDarkTheme
                                          : containerColorLightTheme
                                              .withOpacity(.4),
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                        color: ThemeController.to.getIsDarkMode
                                            ? containerColorDarkTheme
                                            : containerColorLightTheme,
                                      ),
                                    ),
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: Icon(
                                        Icons.arrow_back_ios_new,
                                        size: 12.sp,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        if (controller.getCurrentIndex() == 1 ||
                                            controller.getCurrentIndex() == 2) {
                                          controller.setCurrentIndex(0);
                                        } else if (controller
                                                .getCurrentIndex() ==
                                            3) {
                                          controller.setCurrentIndex(1);
                                        } else if (controller
                                                .getCurrentIndex() ==
                                            4) {
                                          controller.setCurrentIndex(2);
                                        } else {
                                          controller.setCurrentIndex(0);
                                        }
                                      },
                                    ),
                                  ),
                                  [1, 2].contains(controller.getCurrentIndex())
                                      ? Padding(
                                        padding:  Get.locale?.languageCode.compareTo('ar')==0 ?EdgeInsetsGeometry.only(right: 8): EdgeInsets.only(left:8),
                                        child: GestureDetector(
                                          onTap: () {
                                            
                                                   if (controller.getCurrentIndex() ==
                                                  1) {
                                                controller.setCurrentIndex(3);
                                              } else if (controller
                                                      .getCurrentIndex() ==
                                                  2) {
                                                controller.setCurrentIndex(4);
                                              }
                                          },
                                          child: Image.asset("assets/images/png/historyIcon.png",width: 30.w,height: 30.h,)),
                                      )
                                      
                                      
                                      // IconButton(
                                      //     padding: EdgeInsets.zero,
                                      //     onPressed: () {
                                      //       if (controller.getCurrentIndex() ==
                                      //           1) {
                                      //         controller.setCurrentIndex(3);
                                      //       } else if (controller
                                      //               .getCurrentIndex() ==
                                      //           2) {
                                      //         controller.setCurrentIndex(4);
                                      //       }
                                      //     },
                                      //     icon: Icon(Icons.his,
                                      //         size: 25.sp, color: Colors.white)
                                              // )
                                      : SizedBox(
                                          width: 35.w,
                                        ),
                                ],
                              ),
                      ),
                      child: controller.getCurrentIndex() != 2
                          ? SizedBox()
                          : Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: ColumnCardWidget(
                                
                                isCenter: true,
                                title: "avalible_cash".tr,
                                textToolTipe: 'ava_cash_means'.tr,
                                titleStyle: TextStyle(
                                  
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: ThemeController.to.getIsDarkMode
                                      ? containerColorLightTheme
                                      : Colors.white,
                                ),
                                color: Colors.white,
                                textValueSize: 22,
                                value:
                                    "${Functions.moneyFormat(controller.checkCashValue().toStringAsFixed(2))} ${controller.homeController.getUser()?.currency!.currencySign}",
                              ),
                            ),
                    ),
              if (controller.getCurrentIndex() == 0)
                SizedBox(
                  height: Get.height,
                ),
              if (controller.getCurrentIndex() == 0)
                AnimatedImagePosition(
                  isCS: true,
                  key: Key("1"),
                  imagePath: "assets/images/png/csIcon.png",
                  animateFromTop: true,
                  targetTop: 160.h,
                  width: Get.width * 0.9,
                  onTap: () {
                    controller.setCurrentIndex(5);
                    ContactUsNote(context);
                  },
                ),
              if (controller.getCurrentIndex() == 0)
                AnimatedImagePosition(
                  key: Key("2"),
                  imagePath: "assets/images/png/depositIcon.png",
                  animateFromTop: true,
                  targetTop: 310.h,
                  width: Get.width * 0.9,
                  onTap: () {
                    if (controller.homeController
                            .getUser()!
                            .type
                            ?.compareTo('test') ==
                        0) {
                      demoNote(context);
                      return;
                    }
                    double avalible_money = double.parse(
                        controller.homeController.getUser()!.currentValue! != 0
                            ? controller.homeController.getUser()!.currentValue!
                            : controller.homeController.getUser()!.balance!);
                    if (avalible_money == 0) {
                      DepositeNote(context);
                    }
                    controller.setCurrentIndex(1);
                  },
                ),
              if (controller.getCurrentIndex() == 0)
                AnimatedImagePosition(
                  key: Key("3"),
                  imagePath: "assets/images/png/withdrawIcon.png",
                  animateFromTop: false,
                  targetTop: 470.h,
                  width: Get.width * 0.9,
                  onTap: () {
                    if (controller.homeController
                            .getUser()!
                            .type
                            ?.compareTo('test') ==
                        0) {
                      demoNote(context);
                      return;
                    }
                    controller.setCurrentIndex(2);
                    WithrawNote(context, "");
                  },
                ),

              if (controller.getCurrentIndex() == 1)
                controller.getIsLoading()
                    ? SizedBox(
                        height: Get.height,
                        child: Center(
                          child: LoadingLogoWidget(),
                        ),
                      )
                    : DepositFormWidget(),
              if (controller.getCurrentIndex() == 2)
                controller.getIsLoading()
                    ? SizedBox(
                        height: Get.height,
                        child: Center(
                          child: LoadingLogoWidget(),
                        ),
                      )
                    : WithdrawFormWidget(),
              if (controller.getCurrentIndex() == 3)
                controller.getIsLoading()
                    ? SizedBox(
                        height: Get.height,
                        child: Center(
                          child: LoadingLogoWidget(),
                        ),
                      )
                    : OperationListWidget(
                        title: 'history_of_deposits'.tr, marginTop: 32.h),
              if (controller.getCurrentIndex() == 4)
                controller.getIsLoading()
                    ? SizedBox(
                        height: Get.height,
                        child: Center(
                          child: LoadingLogoWidget(),
                        ),
                      )
                    : OperationListWidget(
                        isDepositList: false,
                        title: 'history_of_withdraws'.tr,
                        marginTop: 40.h,
                      ),

              if (controller.getCurrentIndex() == 5)
                controller.contact_us_controller.getIsLoading()
                    ? Center(
                        child: LoadingLogoWidget(),
                      )
                    : ContactPageView(
                        // isDepositList: false,
                        // title: 'history_of_withdraws'.tr,
                        // marginTop: 40.h,
                        ),
              // const OperationButtonDisplayWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

Future<dynamic> WithrawNote(BuildContext context, String amount) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.orange.withOpacity(0.1),
              child: Icon(
                Icons.account_balance_wallet_outlined,
                color: Colors.orange,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              "${"withdow_note1".tr} $amount ${"withdow_note1+".tr}", // "You are about to submit a withdrawal request"
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            // Description
            SizedBox(
              height: 300,
              child: SingleChildScrollView(
                child: Text(
                  "withdow_note2".tr, // Additional note or explanation
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                  textAlign: TextAlign.start,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Get.find<OperationController>().setCurrentIndex(0);
                      Navigator.pop(context);
                    },
                    child: Text("cancel".tr),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Confirm logic here
                      Navigator.pop(context);
                      if (amount.isNotEmpty) {
                         Get.find<OperationController>()
                            .onWithdrawSendButtonClick();
                      } 
                    },
                    child: Text(
                      "_confirmation".tr,
                      style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Future<dynamic> DepositeNote(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: mainColor,
              child: Icon(
                Icons.info_outline_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              "deposite_note1"
                  .tr, // "You are about to submit a withdrawal request"
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            // Description
            Text(
              "deposite_note2".tr, // Additional note or explanation
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Get.toNamed("/support-card");
                      // Navigator.pop(context);
                    },
                    child: Text("read_more".tr),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Confirm logic here
                      Navigator.pop(context);
                    },
                    child: Text(
                      "_confirmation".tr,
                      style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Future<dynamic> demoNote(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.amber,
              child: Icon(
                Icons.warning_amber_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              "demo_mode_title"
                  .tr, // "You are about to submit a withdrawal request"
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            // Description
            Text(
              "demo_mode_subtitle".tr, // Additional note or explanation
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      int index =
                          Get.locale?.languageCode.compareTo('ar') == 0 ? 0 : 4;
                      Get.find<HomeController>().setIndex(index);
                      // Get.toNamed("/support-card");
                      // Navigator.pop(context);
                    },
                    child: Text(
                      "btn_disable_demo".tr,
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Confirm logic here
                      Navigator.pop(context);
                    },
                    child: Text(
                      "ok_".tr,
                      style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Future<dynamic> ContactUsNote(
  BuildContext context,
) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: mainColor.withOpacity(0.1),
              child: Icon(
                Icons.contact_support_sharp,
                color: mainColor,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "contact_us_intro1"
                  .tr, // "You are about to submit a withdrawal request"
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            // Title
            Text(
              "contact_us_intro"
                  .tr, // "You are about to submit a withdrawal request"
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
              textAlign: TextAlign.start,
            ),

            const SizedBox(height: 12),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Confirm logic here
                      Navigator.pop(context);
                    },
                    child: Text(
                      "ok_".tr,
                      style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.white),
                    ),
                  ),
                ),

                // const SizedBox(width: 12),
                // Expanded(
                //   child: SizedBox()
                // ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class OperationButtonDisplayWidget extends GetView<OperationController> {
  const OperationButtonDisplayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        margin: EdgeInsets.only(top: 90.h),
        child: Column(
          children: [
            Container(
              width: 325.w,
              height: 56.h,
              margin: EdgeInsets.only(left: 25.w, right: 25.w),
              padding: EdgeInsets.only(left: 3.w, right: 3.w),
              decoration: BoxDecoration(
                color: ThemeController.to.getIsDarkMode
                    ? containerColorDarkTheme
                    : containerColorLightTheme,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        controller.setIndex(controller.getIndex() == 0 ? 1 : 0);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOut,
                        width: 156.5.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: controller.getIndex() == 0
                              ? (ThemeController.to.getIsDarkMode
                                  ? secondaryColorDarkTheme
                                  : secondaryColor)
                              : Colors.transparent,
                        ),
                        child: Center(
                          child: Text(
                            'withdraw_request'.tr,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: controller.getIndex() == 0
                                  ? Colors.white
                                  : (ThemeController.to.getIsDarkMode
                                      ? unselectedBottomBarItemColorDarkTheme
                                      : unselectedBottomBarItemColorLightTheme),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        controller.setIndex(controller.getIndex() == 0 ? 1 : 0);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOut,
                        width: 156.5.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: controller.getIndex() == 1
                              ? (ThemeController.to.getIsDarkMode
                                  ? mainColorDarkTheme
                                  : mainColor)
                              : Colors.transparent,
                        ),
                        child: Center(
                          child: Text(
                            'deposit_request'.tr,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: controller.getIndex() == 1
                                  ? Colors.white
                                  : (ThemeController.to.getIsDarkMode
                                      ? unselectedBottomBarItemColorDarkTheme
                                      : unselectedBottomBarItemColorLightTheme),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 20.h, left: 16.w, right: 16.w),
              child: Column(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 800),
                    child: controller.getIndex() == 0
                        ? controller.getIsLoading()
                            ? Center(
                                child: LoadingLogoWidget(),
                              )
                            : WithdrawFormWidget()
                        : controller.getIsLoading()
                            ? Center(
                                child: LoadingLogoWidget(),
                              )
                            : DepositFormWidget(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
