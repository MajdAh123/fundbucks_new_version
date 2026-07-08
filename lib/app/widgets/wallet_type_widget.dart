import 'package:fundbucks/app/modules/lanuage_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/generated/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../modules/home/controllers/account_controller.dart';

class WalletTypeWidget extends GetView<AccountController> {
  const WalletTypeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.getIsLoading()
          ? SizedBox()
          : Column(
              children: [
                GetBuilder<LanguageController>(builder: (lancon) {
                  return Container(
                    // height: 52.h,
                    height: 32.h,
                    width: 200.w,
                    margin: EdgeInsets.only(top: 95.h,bottom: 2.h),
                    // padding: EdgeInsets.symmetric(horizontal: 2.w),
                    decoration: BoxDecoration(
                      color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                                    color: !ThemeController.to.getIsDarkMode
                                        ? Colors.black.withOpacity(0.3)
                                        : Colors.grey.withOpacity(0.6),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                      ]
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          // color: Colors.red,
                          margin: EdgeInsets.only(right: 5.w),
                          // margin: EdgeInsets.symmetric(horizontal: 2.w),
                          child: Obx(
                            () => GestureDetector(
                              onTap: () {
                                    Get.bottomSheet(
                                        isScrollControlled: true,
                                        WalletBottomSheet());
                                    // Get.bottomSheet(
                                    //   // isScrollControlled:true,
                                    //   WalletBottomSheet());
                                  },
                              child: Image.asset(
                                Functions.getwalletIcon(
                                  controller.homeController.getActivePlan_id(),
                                ),
                                color:controller.homeController.getActivePlan_id()!=5?null: Functions.getwalletColor(
                                    controller.homeController.getActivePlan_id()),
                                width: 30.w,
                                height: 30.h,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: controller.getPlans().isEmpty
                              ? LoadingLogoWidget(
                                  width: 35,
                                )
                              : GestureDetector(
                                  onTap: () {
                                    Get.bottomSheet(
                                        isScrollControlled: true,
                                        WalletBottomSheet());
                                    // Get.bottomSheet(
                                    //   // isScrollControlled:true,
                                    //   WalletBottomSheet());
                                  },
                                  child: Container(
                                      // color: Colors.green,
                                      child: Obx(
                                    () => Text(
                                      Functions.getTranslateWallet(
                                        lan: Get.locale?.languageCode ?? 'en',
                                        arValue:
                                            controller.getPortfolioSelect()!,
                                      ),
                                      style: TextStyle(
                                        //fontFamily: FontFamily.inter,
                                        fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Functions.getwalletColor(
                                            controller.homeController
                                                .getActivePlan_id()),
                                        // color: Functions.getwalletColor(
                                        //     controller.getPortfolioSelect()!),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  )),
                                ),
                        ),
                        Obx(
                          () => CircleAvatar(
                            radius: 16.r,
                            backgroundColor: Functions.getwalletColor(controller
                                      .homeController
                                      .getActivePlan_id()),
                            child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  Get.bottomSheet(
                                      isScrollControlled: true,
                                      WalletBottomSheet());
                                },
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                )),
                          ),
                        )
                      ],
                    ),
                  );
                }),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text("capital".tr,
                              style: TextStyle(
                                fontSize: 15.sp,
                                //fontFamily: FontFamily.inter,
                                fontWeight: FontWeight.w500,
                                color: ThemeController.to.getIsDarkMode
                                    ? containerColorLightTheme
                                    : Colors.white,
                              )),
                          // SizedBox(height: 4.h),
                          Text(
                            '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(controller.homeController.getUser()!.balance ?? '')}',
                            style: TextStyle(
                              fontSize: 17.sp,
                              //fontFamily: FontFamily.inter,
                              fontWeight: FontWeight.w600,
                              color: ThemeController.to.getIsDarkMode
                                  ? containerColorLightTheme
                                  : Colors.white,
                            ),
                          ),
                        ],
                      ),
                      // Column(
                      //   children: [
                      //     Text("wallet".tr,
                      //         style: TextStyle(
                      //           fontSize: 15.sp,
                      //           //fontFamily: FontFamily.inter,
                      //           fontWeight: FontWeight.w500,
                      //           color: ThemeController.to.getIsDarkMode
                      //               ? containerColorLightTheme
                      //               : Colors.white,
                      //         )),
                      //     SizedBox(height: 4.h),
                      //     Text(
                      //       "145,500.00 \$",
                      //       style: TextStyle(
                      //         fontSize: 16.sp,
                      //         //fontFamily: FontFamily.inter,
                      //         fontWeight: FontWeight.w600,
                      //         color: ThemeController.to.getIsDarkMode
                      //             ? containerColorLightTheme
                      //             : Colors.white,
                      //       ),
                      //     ),
                      //   ],
                      // )
                    ],
                  ),
                )
              ],
            ),
    );
  }

  Container WalletBottomSheet() {
    return Container(
      height: 600.h,
      width: Get.width,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: BoxDecoration(
          color: ThemeController.to.getIsDarkMode
              ? containerColorDarkTheme
              : containerColorLightTheme,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      child: Obx(
        () => controller.getIsLoading()
            ? Center(
                child: LoadingLogoWidget(),
              )
            : Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    width: 80.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.grey[300]),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    "select_your_wallat".tr,
                    style: TextStyle(
                      color: ThemeController.to.getIsDarkMode
                          ? mainColor
                          : mainColor,
                      fontFamily: Get.locale?.languageCode.compareTo('ar') == 0
                          ? FontFamily.tajawal
                          : FontFamily.inter,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 50.h,
                  ),
                  if (controller.getPlans().isEmpty)
                    Text(
                      "no_wallets_found".tr,
                      style: TextStyle(
                        fontSize: 16.sp,
                        //fontFamily: FontFamily.inter,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? containerColorLightTheme
                            : Colors.black,
                      ),
                    ),
                  if (controller.getPlans().isNotEmpty)
                    ...controller.getPlans().map((e) => GestureDetector(
                          onTap: () {
                            controller.homeController
                                .setCurrentActivePlan_id(e.id!);
                            controller.setPortfolioSelect(e.enName,
                                isupdate: true);
                            Get.back();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r
                                    // topLeft: Radius.circular(20.r),
                                    // bottomRight: Radius.circular(20.r),
                                    ),
                                color: ThemeController.to.getIsDarkMode
                                    ? backgroundColorDarkTheme
                                    : Colors.white,
                                    border: Border.all(
                                      color: controller.homeController
                                                  .getActivePlan_id() ==
                                              e.id
                                          ? mainColor
                                          : Colors.transparent,
                                      width: 3,
                                    ),
                                boxShadow: [
                                  BoxShadow(
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.black.withOpacity(0.5)
                                        : Colors.grey.withOpacity(0.3),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ]
                                // boxShadow: [
                                //   BoxShadow(
                                //       color: Functions.getwalletColor(e.id)
                                //           .withOpacity(.5),
                                //       spreadRadius: 3,
                                //       blurRadius: 2,
                                //       offset: Offset(1, 1))
                                // ]
                                ),
                            margin: EdgeInsets.only(bottom: 20.h),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: buildWalletIcon(e.id!),
                                  // Image.asset(
                                  //   Functions.getwalletIcon(e.id),
                                  //   width: 30.w,
                                  //   height: 30.h,
                                  //   // color: Colors.white,
                                  //   color: Functions.getwalletColor(e.id),
                                  //   fit: BoxFit.fill,
                                  // ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      Functions.getTranslate(
                                        enValue: e.enName!,
                                        arValue: e.name!,
                                      ),
                                      style: TextStyle(
                                        // color: Colors.white,
                                        // color: Functions.getwalletColor(
                                        //     e.id), // <-- dropdown item color
                                        fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(getdWalletDesc(e.id!).tr,style: TextStyle(
                                       fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontSize: 12.sp,
                                    ),)
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ))
                ],
              ),
      ),
    );
  }

  Widget buildWalletIcon(int? planId) {
    if (planId == null) return SizedBox();
    if (planId == 4) {
      return CircleAvatar(
        radius: 25,
        backgroundColor: Colors.blue[100],
        child: Image.asset(
          Functions.getwalletIcon(planId),
          fit: BoxFit.fill,
          width: 40,
        ),
      );
    }
    if (planId == 7) {
      return CircleAvatar(
        radius: 25,
        backgroundColor: Colors.yellow[100],
        child: Image.asset(
          Functions.getwalletIcon(planId),
          fit: BoxFit.fill,
          width: 35,
        ),
      );
    }
    if (planId == 5) {
      return CircleAvatar(
        radius: 25,
        backgroundColor: const Color.fromARGB(145, 178, 211, 179),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            Functions.getwalletIcon(planId),
            fit: BoxFit.fill,
            width: 40,
            color: Colors.green[700],
          ),
        ),
      );
    }
    if (planId == 6) {
      return CircleAvatar(
        radius: 25,
        backgroundColor: Colors.blueGrey[100],
        child: Image.asset(
          Functions.getwalletIcon(planId),
          fit: BoxFit.fill,
          width: 40,
        ),
      );
    }
    return SizedBox();
  }


  String getdWalletDesc(int? planId) {
    if (planId == null) return "";
    if (planId == 4) {
      return "portfolio.income";
    }
    if (planId == 7) {
      return "portfolio.flexible";
    }
    if (planId == 5) {
      return "portfolio.growth";
      
    }
    if (planId == 6) {
      return "portfolio.conservative";
    }
    return "";
  }
}
