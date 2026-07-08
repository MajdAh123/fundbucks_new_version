import 'dart:io';

import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

class OperationListWidget extends GetView<OperationController> {
  final String title;
  final double marginTop;
  final bool isDepositList;
  const OperationListWidget({
    Key? key,
    required this.title,
    required this.marginTop,
    this.isDepositList = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        margin: EdgeInsets.only(top:Platform.isIOS?Get.width>450?280: 220:220),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                //fontFamily: FontFamily.inter,
                fontWeight: FontWeight.w600,
                color: ThemeController.to.getIsDarkMode
                    ? containerColorLightTheme
                    : chartTitleColor,
              ),
            ),
            SizedBox(height: 12.h),
            ListView(
              
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: 0),
              reverse:isDepositList,
              children: isDepositList
                  ? controller.getDepositsList().isEmpty
                      ? [
                          Center(
                            child: Text(
                              'no_previous_operations'.tr,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: ThemeController.to.getIsDarkMode
                                    ? unselectedBottomBarItemColorDarkTheme
                                    : unselectedBottomBarItemColorLightTheme,
                              ),
                            ),
                          ),
                        ]
                      : controller
                          .getDepositsList()
                          .map(
                            (e) => OperationItemWidget(
                              fullname: controller.homeController
                                      .getUser()
                                      ?.bankName ??
                                  '',
                              status: e.status ?? 1,
                              trx: e.trx,
                              // fullname: Functions.fullname(
                              //     controller.homeController
                              //         .getUser()
                              //         ?.firstname,
                              //     controller.homeController
                              //         .getUser()
                              //         ?.lastname),
                              bankAccountNumber: controller.homeController
                                  .getUser()
                                  ?.bankUserId,
                              amount: Functions.getAmountOperation(
                                e.amount ?? 0,
                                e.amountDollar ?? 0,
                                e.currency,
                              ),
                              date: e.fromAdmin!
                                  ? intl.DateFormat(Functions.getDateStyle())
                                      .format(e.createdAt!)
                                      .toString()
                                  : intl.DateFormat(Functions.getDateStyle())
                                      .format(e.approveDate ?? DateTime.now())
                                      .toString(),
                            ),
                          )
                          .toList()
                  : controller.getWithdrawsList().isEmpty
                      ? [
                          Center(
                            child: Text(
                              'no_previous_operations'.tr,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: ThemeController.to.getIsDarkMode
                                    ? unselectedBottomBarItemColorDarkTheme
                                    : unselectedBottomBarItemColorLightTheme,
                              ),
                            ),
                          ),
                        ]
                      : controller
                          .getWithdrawsList()
                          .map((e) => OperationItemWidget(
                                isWithdrwa: true,
                                fullname: controller.homeController
                                        .getUser()
                                        ?.bankName ??
                                    '',
                                // fullname: Functions.fullname(
                                //     controller.homeController
                                //         .getUser()
                                //         ?.firstname,
                                //     controller.homeController
                                //         .getUser()
                                //         ?.lastname),
                                status: e.status ?? 1,
                                trx: e.trx,
                                bankAccountNumber: controller.homeController
                                    .getUser()
                                    ?.bankUserId,
                                amount: Functions.getAmountOperation(
                                  e.amount ?? 0,
                                  e.amountDollar ?? 0,
                                  e.currency,
                                ),
                                date: intl.DateFormat(Functions.getDateStyle())
                                    .format(e.createdAt!)
                                    .toString(),
                              ))
                          .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
