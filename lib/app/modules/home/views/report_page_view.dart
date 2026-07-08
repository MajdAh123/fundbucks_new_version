import 'package:fundbucks/app/modules/home/controllers/report_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/moneyAnimation.dart';
import 'package:fundbucks/app/widgets/page_header_widget.dart';
import 'package:fundbucks/app/widgets/report_list_widget.dart';
import 'package:fundbucks/app/widgets/summery_reports.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'account_page_view.dart';

class ReportPageView extends GetView<ReportController> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading.value
          ? Center(child: LoadingLogoWidget())
          : EasyRefresh(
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
                controller.setTotalDeposits(0);
                controller.setTotalWithdraws(0);
                controller.setStartInvestment(0);
                controller.setEndInvestment(0);
                controller.setInvestmentDifference(0);
                controller.setInvestmentPercent(0);
                controller.setStartDate('');
                controller.setEndDate('');
                controller.toTextEditingController.value.text = '';
                controller.fromTextEditingController.value.text = '';
                controller.getReports();
                controller.sendReport();
              },
              onLoad: () async {},
              child: SingleChildScrollView(
                controller: controller.scrollController,
                child: Stack(
                  children: [
                    Container(
                      height: 280.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(40.r),
                          bottomRight: Radius.circular(40.r),
                        ),
                        color: ThemeController.to.getIsDarkMode
                            ? mainColorDarkTheme
                            : mainColor,
                      ),
                    ),

                    PageHeaderWidget(
                      title: 'the_reports'.tr,
                      paddingTop: 20,
                    ),
                    // const ReportInfoCardWidget(),
                    Padding(
                      padding: EdgeInsets.only(top: 150.h),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: ThemeController.to.getIsDarkMode
                                      ? containerColorDarkTheme.withOpacity(.5)
                                      : containerColorLightTheme
                                          .withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(40.r),
                                ),
                                child: ToggleSwitch(
                                  customWidths: [Get.width*.4,Get.width*.4],
                                  // fontSize: 30,
                                  minWidth: 90.0,
                                  cornerRadius: 20.0,
                                  activeBgColors: [
                                    [
                                      ThemeController.to.getIsDarkMode
                                          ? mainColorDarkTheme
                                          : mainColor
                                    ],
                                    [
                                      ThemeController.to.getIsDarkMode
                                          ? mainColorDarkTheme
                                          : mainColor
                                    ]
                                  ],
                                  activeFgColor: Colors.white,
                                  inactiveBgColor: Colors.transparent,
                                  inactiveFgColor: Colors.white,
                                  initialLabelIndex: controller.getCurrentIndex(),
                                  totalSwitches: 2,
                                  labels: [
                                    'summery_report'.tr,
                                    'the_reports'.tr
                                  ],
                                  radiusStyle: true,
                                  onToggle: (int? index) =>
                                      controller.toggleCurrentIndex(index!),
                                ),
                              ),
                            ],
                          ),
                          // Text("profite".tr)

                          Obx(() => [
                                SummeryWidget(),
                                ReportListWidget(
                                  title: 'next report after 15 days'.tr,
                                  marginTop: 0.h,
                                ),
                              ][controller.getCurrentIndex()]),
                        ],
                      ),
                    ),

                    // controller.isLoading.value
                    //     ? Center(
                    //         child: SizedBox(
                    //           width: 20.w,
                    //           height: 20.h,
                    //           child: CircularProgressIndicator(),
                    //         ),
                    //       )
                    //     : Container(
                    //         width: 375.w,
                    //         height: 120.h,
                    //         margin: EdgeInsets.only(top: 360.h),
                    //         child: CustomPaint(
                    //           painter: BalanceWidgetPainter(
                    //             color: controller.getInvestmentDifference() == 0
                    //                 ? Colors.grey
                    //                 : controller.getIfInvestmentPositive()
                    //                     ? activeTextColor
                    //                     : secondaryColor,
                    //           ),
                    //           child: Stack(
                    //             children: [
                    //               SizedBox(height: 20.h),
                    //               Row(
                    //                 mainAxisAlignment: MainAxisAlignment.center,
                    //                 children: [
                    //                   Container(
                    //                     margin: EdgeInsets.only(top: 8.5.h),
                    //                     child: Text(
                    //                       Functions.getCurrency(controller
                    //                               .homeController
                    //                               .getUser()) +
                    //                           Functions.moneyFormat(controller
                    //                                       .getInvestmentDifference() <
                    //                                   0
                    //                               ? (controller
                    //                                           .getInvestmentDifference() *
                    //                                       -1.0)
                    //                                   .toString()
                    //                               : controller
                    //                                   .getInvestmentDifference()
                    //                                   .toString()),
                    //                       style: TextStyle(
                    //                         fontSize: 13.sp,
                    //                         fontWeight: FontWeight.w500,
                    //                         color: Colors.white,
                    //                       ),
                    //                     ),
                    //                   ),
                    //                   SizedBox(width: 3.w),
                    //                   Iconify(
                    //                     controller.getInvestmentDifference() ==
                    //                             0
                    //                         ? Get.locale?.languageCode
                    //                                     .compareTo('ar') ==
                    //                                 0
                    //                             ? Bi.arrow_left_short
                    //                             : Bi.arrow_right_short
                    //                         : controller
                    //                                 .getIfInvestmentPositive()
                    //                             ? Bi.arrow_up_short
                    //                             : Bi.arrow_down_short,
                    //                     color: Colors.white,
                    //                   ),
                    //                 ],
                    //               ),
                    //               Positioned(
                    //                 left: 10.h,
                    //                 bottom: 50.h,
                    //                 child: Container(
                    //                   margin: EdgeInsets.symmetric(
                    //                       horizontal: 15.w),
                    //                   child: Text(
                    //                     Get.locale?.languageCode
                    //                                 .compareTo('ar') ==
                    //                             0
                    //                         ? 'end_date'.trParams({
                    //                             'date': controller
                    //                                     .getEndDate()
                    //                                     .isNotEmpty
                    //                                 ? controller.getDate(
                    //                                     controller.getEndDate())
                    //                                 : controller
                    //                                     .getInitialDateText(
                    //                                         '00/00/0000'),
                    //                           })
                    //                         : 'start_date'.trParams({
                    //                             'date': controller
                    //                                     .getStartDate()
                    //                                     .isNotEmpty
                    //                                 ? controller.getDate(
                    //                                     controller
                    //                                         .getStartDate())
                    //                                 : controller
                    //                                     .getInitialDateText(
                    //                                         '00/00/0000'),
                    //                           }),
                    //                     style: TextStyle(
                    //                       fontSize: 13.sp,
                    //                       fontWeight: FontWeight.w500,
                    //                       color: Colors.grey,
                    //                     ),
                    //                   ),
                    //                 ),
                    //               ),
                    //               Positioned(
                    //                 left: 10.h,
                    //                 bottom: 70.h,
                    //                 child: Container(
                    //                   margin: EdgeInsets.symmetric(
                    //                       horizontal: 15.w),
                    //                   child: Text(
                    //                     Get.locale?.languageCode
                    //                                 .compareTo('ar') ==
                    //                             0
                    //                         ? Functions.getCurrency(controller
                    //                                 .homeController
                    //                                 .getUser()) +
                    //                             Functions.moneyFormat(controller
                    //                                 .getEndInvestment()
                    //                                 .toString())
                    //                         : Functions.getCurrency(controller
                    //                                 .homeController
                    //                                 .getUser()) +
                    //                             Functions.moneyFormat(controller
                    //                                 .getStartInvestment()
                    //                                 .toString()),
                    //                     style: TextStyle(
                    //                         fontSize: 13.sp,
                    //                         fontWeight: FontWeight.w500,
                    //                         color: controller.getTextColor(
                    //                           Get.locale?.languageCode
                    //                                       .compareTo('ar') ==
                    //                                   0
                    //                               ? controller
                    //                                   .getEndInvestment()
                    //                               : controller
                    //                                   .getStartInvestment(),
                    //                         )),
                    //                   ),
                    //                 ),
                    //               ),
                    //               Positioned(
                    //                 right: 10.h,
                    //                 bottom: 50.h,
                    //                 child: Container(
                    //                   margin: EdgeInsets.symmetric(
                    //                       horizontal: 15.w),
                    //                   child: Text(
                    //                     Get.locale?.languageCode
                    //                                 .compareTo('ar') ==
                    //                             0
                    //                         ? 'start_date'.trParams({
                    //                             'date': controller
                    //                                     .getStartDate()
                    //                                     .isNotEmpty
                    //                                 ? controller.getDate(
                    //                                     controller
                    //                                         .getStartDate())
                    //                                 : controller
                    //                                     .getInitialDateText(
                    //                                         '00/00/0000'),
                    //                           })
                    //                         : 'end_date'.trParams({
                    //                             'date': controller
                    //                                     .getEndDate()
                    //                                     .isNotEmpty
                    //                                 ? controller.getDate(
                    //                                     controller.getEndDate())
                    //                                 : controller
                    //                                     .getInitialDateText(
                    //                                         '00/00/0000'),
                    //                           }),
                    //                     style: TextStyle(
                    //                       fontSize: 13.sp,
                    //                       fontWeight: FontWeight.w500,
                    //                       color: Colors.grey,
                    //                     ),
                    //                   ),
                    //                 ),
                    //               ),
                    //               Positioned(
                    //                 right: 10.h,
                    //                 bottom: 70.h,
                    //                 child: Container(
                    //                   margin: EdgeInsets.symmetric(
                    //                       horizontal: 15.w),
                    //                   child: Text(
                    //                     Get.locale?.languageCode
                    //                                 .compareTo('ar') ==
                    //                             0
                    //                         ? Functions.getCurrency(controller
                    //                                 .homeController
                    //                                 .getUser()) +
                    //                             Functions.moneyFormat(controller
                    //                                 .getStartInvestment()
                    //                                 .toString())
                    //                         : Functions.getCurrency(controller
                    //                                 .homeController
                    //                                 .getUser()) +
                    //                             Functions.moneyFormat(controller
                    //                                 .getEndInvestment()
                    //                                 .toString()),
                    //                     style: TextStyle(
                    //                       fontSize: 13.sp,
                    //                       fontWeight: FontWeight.w500,
                    //                       color: controller.getTextColor(
                    //                         Get.locale?.languageCode
                    //                                     .compareTo('ar') ==
                    //                                 0
                    //                             ? controller
                    //                                 .getStartInvestment()
                    //                             : controller.getEndInvestment(),
                    //                       ),
                    //                     ),
                    //                   ),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    // Container(
                    //   margin: EdgeInsets.only(top: 315.h),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     children: [
                    //       Text(
                    //         '%' +
                    //             Functions.formatPercent(
                    //                 controller.getInvestmentPercent() < 0
                    //                     ? (controller.getInvestmentPercent() *
                    //                         -1.0)
                    //                     : controller.getInvestmentPercent()),
                    //         style: TextStyle(
                    //           fontSize: 14.sp,
                    //           fontWeight: FontWeight.w500,
                    //           color: controller.getInvestmentDifference() == 0
                    //               ? Colors.grey
                    //               : controller.getIfInvestmentPositive()
                    //                   ? activeTextColor
                    //                   : secondaryColor,
                    //         ),
                    //       ),
                    //       SizedBox(width: 3.w),
                    //       Iconify(
                    //         controller.getInvestmentDifference() == 0
                    //             ? Get.locale?.languageCode.compareTo('ar') == 0
                    //                 ? Bi.arrow_left_short
                    //                 : Bi.arrow_right_short
                    //             : controller.getIfInvestmentPositive()
                    //                 ? Bi.arrow_up_short
                    //                 : Bi.arrow_down_short,
                    //         color: controller.getInvestmentDifference() == 0
                    //             ? Colors.grey
                    //             : controller.getIfInvestmentPositive()
                    //                 ? activeTextColor
                    //                 : secondaryColor,
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    MoneyAnimation(),
                  ],
                ),
              ),
            ),
    );
  }
}
