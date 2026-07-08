import 'package:fundbucks/app/data/models/referral_models.dart';
import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/marketing/controllers/marketing_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

class UsingMarket extends GetView<MarketingController> {
  const UsingMarket({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: ThemeController.to.getIsDarkMode
                ? mainColorDarkTheme
                : mainColor,
          ),
          child: Obx(
            () {
              ReferralResponse ref = controller.getRefferal();
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(5.r),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Color(0xFFDDE42B).withOpacity(.4)),
                          child: Icon(
                            Icons.workspace_premium_rounded,
                            size: 30,
                            color: Color(0xFFDDE42B),
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "level_marketing".tr,
                                style: TextStyle(
                                    fontSize: 10, color: Colors.white70),
                              ),
                              Text(
                                ref.referralLevel!.name,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              )
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              ref.referralLevel!.commissionRate == "0.00%"
                                  ? ""
                                  : "comissone".tr,
                              style: TextStyle(
                                  fontSize: 10, color: Colors.white70),
                            ),
                            Text(
                              ref.referralLevel!.commissionRate == "0.00%"
                                  ? ""
                                  : ref.referralLevel!.commissionRate,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          thumbShape: SliderComponentShape.noThumb,
                        ),
                        child: Slider(
                          value: ref.referredUsersCount!.toDouble(),
                          onChanged: (value) {},
                          max: ref.referralLevel!.maxRequired.toDouble(),
                          activeColor: Color(0xFFDDE42B),

                          // allowedInteraction: SliderInteraction.tapAndSlide,
                          inactiveColor: Colors.white30,

                          // secondaryActiveColor: Col,
                        )),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      children: [
                        Text(
                          "${ref.referralLevel!.maxRequired - ref.referredUsersCount!} ${"referrals_remaining_to_next".tr} "
                              .tr,
                          style: TextStyle(fontSize: 9, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: ThemeController.to.getIsDarkMode
                ? mainColorDarkTheme
                : mainColor,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    "Your_referral_code".tr,
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Container(
                    width: 120.w,
                    height: 35.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: ThemeController.to.getIsDarkMode
                            ? Colors.black26
                            : Colors.white24),
                    child: Center(
                      child: Obx(
                        () => Text(
                          controller.getRefferal().referralCode ?? "",
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: .1,
                              color: ThemeController.to.getIsDarkMode
                                  ? greyColor
                                  : Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 10.w,
              ),
              GestureDetector(
                onTap: () => controller.copyMyCode(context),
                child: Container(
                  width: 50.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.black26
                          : Colors.white24),
                  child: Center(
                      child: Icon(
                    Icons.file_copy,
                    color: ThemeController.to.getIsDarkMode
                        ? greyColor
                        : Colors.white,
                    size: 20,
                  )),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              GestureDetector(
                onTap: controller.shareMyCode,
                child: Container(
                  width: 50.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.black26
                          : Colors.white24),
                  child: Center(
                      child: Icon(
                    Icons.share,
                    color: ThemeController.to.getIsDarkMode
                        ? greyColor
                        : Colors.white,
                    size: 20,
                  )),
                ),
              )
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          child: Obx(
            () {
              ReferralResponse ref = controller.getRefferal();
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: Get.width * .43,
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: ThemeController.to.getIsDarkMode
                            ? containerColorDarkTheme
                            : containerColorLightTheme,
                        boxShadow: [
                          BoxShadow(
                              color: !ThemeController.to.getIsDarkMode
                                  ? containerColorDarkTheme.withOpacity(.5)
                                  : containerColorLightTheme.withOpacity(.5),
                              // spreadRadius: 1,
                              blurRadius: 1,
                              offset: Offset(2, 1))
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.r),
                                  color: Color(0xFF0021f2).withOpacity(.3)),
                              padding: EdgeInsets.all(2.r),
                              child: Icon(
                                Icons.group_sharp,
                                color: Color(0xFF0021f2),
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(
                              "my_refferals".tr,
                              style: TextStyle(
                                  color: ThemeController.to.getIsDarkMode
                                      ? Colors.grey
                                      : Colors.black87,
                                  fontSize: 13),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Text(
                          ref.referredUsersCount.toString(),
                          style: TextStyle(
                              color: ThemeController.to.getIsDarkMode
                                  ? Colors.grey
                                  : Colors.black87,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        // Row(
                        //   children: [
                        //     Icon(
                        //       Icons.arrow_upward_rounded,
                        //       size: 15,
                        //       color: successColor,
                        //     ),
                        //     SizedBox(
                        //       width: 5.w,
                        //     ),
                        //     Text(
                        //       "+12,5%",
                        //       style: TextStyle(
                        //           color: successColor,
                        //           fontSize: 11,
                        //           fontWeight: FontWeight.bold),
                        //     )
                        //   ],
                        // )
                      ],
                    ),
                  ),
                  Container(
                    width: Get.width * .43,
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: ThemeController.to.getIsDarkMode
                            ? containerColorDarkTheme
                            : containerColorLightTheme,
                        boxShadow: [
                          BoxShadow(
                              color: !ThemeController.to.getIsDarkMode
                                  ? containerColorDarkTheme.withOpacity(.5)
                                  : containerColorLightTheme.withOpacity(.5),
                              // spreadRadius: 1,
                              blurRadius: 1,
                              offset: Offset(2, 1))
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.r),
                                  color: successColor.withOpacity(.3)),
                              padding: EdgeInsets.all(2.r),
                              child: Icon(
                                Icons.ssid_chart_rounded,
                                color: successColor,
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(
                              "total_profite".tr,
                              style: TextStyle(
                                  color: ThemeController.to.getIsDarkMode
                                      ? Colors.grey
                                      : Colors.black87,
                                  fontSize: 13),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Text(
                          "\$${ref.currentCommission}",
                          style: TextStyle(
                              color: ThemeController.to.getIsDarkMode
                                  ? Colors.grey
                                  : Colors.black87,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        // Row(
                        //   children: [
                        //     Icon(
                        //       Icons.arrow_upward_rounded,
                        //       size: 15,
                        //       color: successColor,
                        //     ),
                        //     SizedBox(
                        //       width: 5.w,
                        //     ),
                        //     Text(
                        //       "+8,2%",
                        //       style: TextStyle(
                        //           color: successColor,
                        //           fontSize: 11,
                        //           fontWeight: FontWeight.bold),
                        //     )
                        //   ],
                        // )
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: TextButton(
            onPressed: () {
              Get.bottomSheet(Container(
                width: Get.width,
                height: 300.h,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25.r))),
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 5,
                      color: greyColor,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "transfer_commision".tr,
                      style: TextStyle(
                        color: ThemeController.to.getIsDarkMode
                            ? mainColorDarkTheme
                            : mainColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                        child: Obx(
                      () => controller.getRefferal().currentCommission! < 1000
                          ? Center(
                              child: Text(
                              "minemum_amount_to_withdraw".tr,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ))
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                     Navigator.pop(context);
                                    confirmationDialog(
                                        context,
                                        "withdraw_commision_intro".tr,
                                        "withdraw_commisio_desc".tr
                                            , () {
                                      controller.sendWithdrawRequest();
                                    });
                                  },
                                  child: Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 15.w),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 10.h, horizontal: 15.w),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: greyColor),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Material(
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                          elevation: 5,
                                          color:
                                              ThemeController.to.getIsDarkMode
                                                  ? containerColorDarkTheme
                                                  : containerColorLightTheme,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Icon(
                                              CupertinoIcons.arrow_up,
                                              size: 20,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "withdraw_commision".tr,
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: ThemeController
                                                          .to.getIsDarkMode
                                                      ? Colors.white70
                                                      : Colors.black),
                                            ),
                                            // SizedBox(height: 5.h,),
                                            Text(
                                              "withdraw_to_bank_account".tr,
                                              style: TextStyle(
                                                  color: greyColor,
                                                  fontSize: 12),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                    confirmationDialog(
                                        context,
                                        "depo_commision_intro".tr,
                                        "${"depo_commisio_desc".tr} ${Functions.getTranslateWallet(
                                              lan: Get.locale?.languageCode ??
                                                  'en',
                                              arValue:
                                                  Get.find<AccountController>()
                                                      .getPortfolioSelect()!,
                                            )}"
                                            , () {
                                      controller.sendDepositRequest();
                                    });
                                  },
                                  child: Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 15.w),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 10.h, horizontal: 15.w),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: greyColor),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Material(
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                          color:
                                              ThemeController.to.getIsDarkMode
                                                  ? containerColorDarkTheme
                                                  : containerColorLightTheme,
                                          elevation: 5,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Icon(
                                              Icons
                                                  .account_balance_wallet_outlined,
                                              size: 20,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "add_to_wallet".tr,
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: ThemeController
                                                          .to.getIsDarkMode
                                                      ? Colors.white70
                                                      : Colors.black),
                                            ),
                                            // SizedBox(height: 5.h,),
                                            Text(
                                              "withdraw_to_your_wallet".tr,
                                              style: TextStyle(
                                                  color: greyColor,
                                                  fontSize: 12),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                    ))
                  ],
                ),
              ));
            },
            style: TextButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              // primary: mainColor,
              backgroundColor: ThemeController.to.getIsDarkMode
                  ? mainColorDarkTheme
                  : mainColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'transfer_commision'.tr,
                  style: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          // height: 300.h,
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          padding:
              EdgeInsets.only(top: 20.h, right: 20.w, left: 20.w, bottom: 20.h),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              boxShadow: [
                BoxShadow(
                    color: !ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme.withOpacity(.5)
                        : containerColorLightTheme.withOpacity(.2),
                    spreadRadius: 1,
                    blurRadius: 1,
                    offset: Offset(2, 1))
              ]),
          child: Obx(
            () {
              ReferralResponse ref = controller.getRefferal();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Text(
                      "last_transation".tr,
                      style: TextStyle(
                          fontSize: 15,
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.black,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),

                  ...ref.recentCommissions!
                      .map((e) => Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: greyColor.withOpacity(.5)))),
                            child: ListTile(
                              trailing: Text(
                                "\$${e.amount}",
                                style: TextStyle(
                                    color: Colors.green[700],
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold),
                              ),
                              title: Text(
                                "#${e.user}",
                                style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.grey
                                        : Colors.black,
                                    fontSize: 14),
                              ),
                              subtitle: Row(
                                children: [
                                  Icon(
                                    Icons.history_rounded,
                                    size: 15,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    intl.DateFormat('yyyy-MM-dd')
                                        .format(e.createdAt),
                                    style: TextStyle(
                                        fontSize: 11, color: Colors.grey),
                                  )
                                ],
                              ),
                              leading: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.r),
                                    color: Color(0xFF5c4c9a).withOpacity(.3)),
                                padding: EdgeInsets.all(2.r),
                                child: Icon(
                                  CupertinoIcons.gift_fill,
                                  color: Color(0xFF5c4c9a),
                                  size: 20,
                                ),
                              ),
                            ),
                          ))
                      .toList()
                  // for (int i = 0; i < 3; i++)
                ],
              );
            },
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        Container(
          // height: 300.h,
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          padding:
              EdgeInsets.only(top: 20.h, right: 20.w, left: 20.w, bottom: 20.h),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              boxShadow: [
                BoxShadow(
                    color: !ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme.withOpacity(.5)
                        : containerColorLightTheme.withOpacity(.2),
                    spreadRadius: 1,
                    blurRadius: 1,
                    offset: Offset(2, 1))
              ]),
          child: Obx(
            () {
              ReferralResponse ref = controller.getRefferal();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Text(
                      "${"level_features".tr} ${ref.referralLevel!.name}",
                      style: TextStyle(
                          fontSize: 16,
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : Colors.black,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  ...ref.referralLevel!.features.map((e) => Container(
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: greyColor.withOpacity(.5)))),
                        child: ListTile(
                          title: Text(
                            e,
                            style: TextStyle(
                                color: ThemeController.to.getIsDarkMode
                                    ? Colors.grey
                                    : Colors.black,
                                fontSize: 15),
                          ),
                          leading: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.r),
                                color: Color(0xFFDDE42B).withOpacity(.2)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3.r, horizontal: 5.r),
                            child: Icon(
                              Icons.workspace_premium_outlined,
                              color: Color.fromARGB(255, 213, 221, 0),
                              size: 20,
                            ),
                          ),
                        ),
                      ))
                ],
              );
            },
          ),
        ),
        SizedBox(
          height: 50.h,
        ),
      ],
    );
  }

  Future<dynamic> confirmationDialog(
    BuildContext context,
    String title,
    String content,
    VoidCallback onConfirm,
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
                title, // "You are about to submit a withdrawal request"
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              // Title
              Text(
                content, // "You are about to submit a withdrawal request"
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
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
                        onConfirm();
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

                  const SizedBox(width: 12),
                  Expanded(
                    child: TextButton(
                      // style: ElevatedButton.styleFrom(
                      //   backgroundColor: mainColor,
                      //   shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(12),
                      //   ),
                      // ),
                      onPressed: () {
                        // Confirm logic here
                        Navigator.pop(context);
                      },
                      child: Text(
                        "cancel".tr,
                        style: TextStyle(
                            color: ThemeController.to.getIsDarkMode
                                ? mainColorDarkTheme
                                : mainColor),
                      ),
                    ),
                  ),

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
}
