import 'package:fundbucks/app/modules/home/views/account_page_view.dart';
import 'package:fundbucks/app/modules/marketing/controllers/marketing_controller.dart';
import 'package:fundbucks/app/modules/marketing/views/%20Widget/using-market.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import ' Widget/not_using_market.dart';

class MarketingPage extends StatelessWidget {
  const MarketingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      body: MarketingViewPage(),
    );
  }
}

class MarketingViewPage extends GetView<MarketingController> {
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
        triggerOffset: 12,
        clamping: false,
      ),
      onRefresh: () {
        controller.getReferral();
        // controller.clearAllForms();
        // controller.getOperations();
      },
      onLoad: () async {},
      child: SingleChildScrollView(
        controller: controller.scrollController,
        child: Column(
          children: [
            Obx(
              () => Stack(
                children: [
                  Container(
                    height: 160.h,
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
                  PageHeaderWidget(
                    title: 'affiliate_marketing_new'.tr,
                    isMartketing: false,
                    canBack: false,
                    leading: Row(
                      children: [
                        // InkWell(
                        //   onTap: () => Navigator.of(context).pop(),
                        //   child: Container(
                        //     width: 32.67.w,
                        //     height: 32.67.h,
                        //     padding: EdgeInsets.symmetric(vertical: 3.h),
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(10),
                        //       border: Border.all(
                        //         width: 4,
                        //         color: Colors.white.withOpacity(0.2),
                        //       ),
                        //       color: Colors.transparent,
                        //     ),
                        //     child: SizedBox(
                        //       width: 13.79.w,
                        //       height: 14.83.h,
                        //       child: Iconify(
                        //         Get.locale?.languageCode.compareTo('ar') == 0
                        //             ? MaterialSymbols.arrow_forward_rounded
                        //             : MaterialSymbols.arrow_back_rounded,
                        //         color: Colors.white,
                        //         size: 15,
                        //       ),
                        //     ),
                        //     // color: Colors.white,
                        //   ),
                        // ),
                        SizedBox(
                          width: 62,
                        ),
                      ],
                    ),
                    // leading:
                    // Obx(
                    //   () => controller.getCurrentIndex() == 0
                    //       ? SizedBox(width: 65.w)
                    //       : Row(
                    //           children: [
                    //             Container(
                    //               height: 22.h,
                    //               width: 22.w,
                    //               decoration: BoxDecoration(
                    //                 color: ThemeController.to.getIsDarkMode
                    //                     ? containerColorDarkTheme
                    //                     : containerColorLightTheme.withOpacity(.4),
                    //                 borderRadius: BorderRadius.circular(5),
                    //                 border: Border.all(
                    //                   color: ThemeController.to.getIsDarkMode
                    //                       ? containerColorDarkTheme
                    //                       : containerColorLightTheme,
                    //                 ),
                    //               ),
                    //               child: IconButton(
                    //                 padding: EdgeInsets.zero,
                    //                 icon: Icon(
                    //                   Icons.arrow_back_ios_new,
                    //                   size: 12.sp,
                    //                   color: Colors.white,
                    //                 ),
                    //                 onPressed: () {
                    //                   if (controller.getCurrentIndex() == 1 ||
                    //                       controller.getCurrentIndex() == 2) {
                    //                     controller.setCurrentIndex(0);
                    //                   } else if (controller.getCurrentIndex() ==
                    //                       3) {
                    //                     controller.setCurrentIndex(1);
                    //                   } else if (controller.getCurrentIndex() ==
                    //                       4) {
                    //                     controller.setCurrentIndex(2);
                    //                   } else {
                    //                     controller.setCurrentIndex(0);
                    //                   }
                    //                 },
                    //               ),
                    //             ),
                    //             [1, 2].contains(controller.getCurrentIndex())
                    //                 ? IconButton(
                    //                     padding: EdgeInsets.zero,
                    //                     onPressed: () {
                    //                       if (controller.getCurrentIndex() == 1) {
                    //                         controller.setCurrentIndex(3);
                    //                       } else if (controller.getCurrentIndex() ==
                    //                           2) {
                    //                         controller.setCurrentIndex(4);
                    //                       }
                    //                     },
                    //                     icon: Icon(Icons.history_rounded,
                    //                         size: 25.sp, color: Colors.white))
                    //                 : SizedBox(
                    //                     width: 35.w,
                    //                   ),
                    //           ],
                    //         ),
                    // ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Obx(() => controller.isLoading.isTrue?  Center(child: LoadingLogoWidget(),):
           
         controller.getRefferal().recentCommissions==null||  controller.getRefferal().recentCommissions!.isEmpty?
           NotUsingMarket():
            UsingMarket(),)
            // NotUsingMarket()
          ],
        ),
      ),
    );
  }
}
