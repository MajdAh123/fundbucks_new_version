import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/constant.dart';
import 'package:fundbucks/app/utils/screen_util.dart';
import 'package:fundbucks/app/widgets/fb_date_time_picker_field.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ic.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:timezone/standalone.dart' as tz;
import '../modules/home/controllers/report_controller.dart';
import '../utils/functions.dart';
import 'column_card_widget.dart';

class SummeryWidget extends GetView<ReportController> {
  const SummeryWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10.h),
        ColumnCardWidget(
          title: 'current_value'.tr,
          value:
              '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(double.parse(controller.homeController.getUser()!.currentValue!) != 0 ? controller.homeController.getUser()!.currentValue! : controller.homeController.getUser()!.balance!)}',
          // maxWidth: 150.w,
          isCenter: true,
          titleStyle: TextStyle(
            fontSize: 16.sp,
            //fontFamily: FontFamily.inter,
            fontWeight: FontWeight.w400,
            color: ThemeController.to.getIsDarkMode
                ? unselectedBottomBarItemColorDarkTheme
                : Colors.white,
          ),
          textValueSize: 22.sp,
          color: ThemeController.to.getIsDarkMode ? greyColor : Colors.white,
        ),
        controller.isLoading.value
            ? Center(
                child: SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: LoadingLogoWidget(),
                ),
              )
            : ReportSammery(),
        Container(
          margin: EdgeInsets.only(left: 25.w, right: 25.w, top: 20.h),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              borderRadius: BorderRadius.circular(25.r),
              boxShadow: [
                BoxShadow(
                    color: !ThemeController.to.getIsDarkMode
                        ? Colors.black.withOpacity(0.2)
                        : Colors.grey.withOpacity(0.2),
                    blurRadius: 1,
            offset: Offset(1, 2),
            
            spreadRadius: 1,)
              ]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'select_time_period'.tr,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: ThemeController.to.getIsDarkMode
                          ? unselectedBottomBarItemColorDarkTheme
                          : unselectedBottomBarItemColorLightTheme,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              GetBuilder<ReportController>(
                builder: (ctx) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${"from".tr}:',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      SizedBox(height: 7.h),
                      Obx(
                        () => Theme(
                          data: ThemeController.to.getIsDarkMode
                              ? ThemeData.dark(useMaterial3: true).copyWith(
                                  colorScheme: ColorScheme.fromSeed(
                                      brightness: Brightness.dark,
                                      seedColor: Colors.blue))
                              : ThemeData.light().copyWith(
                                  colorScheme:
                                      ColorScheme.fromSeed(seedColor: Colors.blue)),
                          child: FBDatePickerField(
                            controller: controller.fromTextEditingController.value,
                            autovalidate: false,
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return 'required_field'.trParams({
                                  'name': 'start_date'.trParams({
                                    'date': '',
                                  }),
                                });
                              }
                              return null;
                            },
                            initialDate: DateTime.tryParse(controller.fromTextEditingController.value.text),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            dateLabelText: 'Date',
                            decoration: InputDecoration(
                              suffixIcon: Padding(
                                padding: marginHorizontalBasedOnLanguage(11.w),
                                child: Iconify(
                                  Ic.twotone_date_range,
                                  size: 27,
                                  color: ThemeController.to.getIsDarkMode
                                      ? bottomBarItemColorDarkTheme
                                      : mainColor,
                                ),
                              ),
                              suffixIconConstraints:
                                  BoxConstraints(maxWidth: 27.w, maxHeight: 27.h),
                              fillColor: ThemeController.to.getIsDarkMode
                                  ? containerColorDarkTheme
                                  : containerColorLightTheme,
                              filled: true,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                                borderSide: BorderSide(
                                  color: strokeColor,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: BorderSide(
                                  color: ThemeController.to.getIsDarkMode
                                      ? greyColor.withOpacity(.39)
                                      : strokeColor,
                                  width: 1.0,
                                ),
                              ),
                              errorText: controller.fromDateError.value.isEmpty
                                  ? null
                                  : controller.fromDateError.value,
                            ),
                            onChanged: (val) => controller.validateFromDate(),
                            onSaved: (val) => print(val),
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeController.to.getIsDarkMode
                                  ? unselectedBottomBarItemColorDarkTheme
                                  : unselectedBottomBarItemColorLightTheme,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              ),
              SizedBox(height: 10.h),
              GetBuilder<ReportController>(
                builder: (ctx) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${"to".tr}:',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      SizedBox(height: 7.h),
                      Obx(
                        () => Theme(
                          data: ThemeController.to.getIsDarkMode
                              ? ThemeData.dark(useMaterial3: true).copyWith(
                                  colorScheme: ColorScheme.fromSeed(
                                      brightness: Brightness.dark,
                                      seedColor: Colors.blue))
                              : ThemeData.light().copyWith(
                                  colorScheme:
                                      ColorScheme.fromSeed(seedColor: Colors.blue)),
                          child: FBDatePickerField(
                            controller: controller.toTextEditingController.value,
                            autovalidate: false,
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return 'required_field'.trParams({
                                  'name': 'end_date'.trParams({
                                    'date': '',
                                  }),
                                });
                              }
                              if (value != null) {
                                if (controller.fromTextEditingController.value.text
                                    .isNotEmpty) {
                                  DateTime from = DateTime.parse(controller
                                      .fromTextEditingController.value.text);
                                  DateTime to = DateTime.parse(value);
                                  if (!to.isAfter(from)) {
                                    return 'start_date_before_end_date'.tr;
                                  }
                                }
                              }
                              return null;
                            },
                            firstDate: DateTime(2000),
                            lastDate: DateTime(
                              tz.TZDateTime.now(kuwaitTimezoneLocation).year,
                              tz.TZDateTime.now(kuwaitTimezoneLocation).month,
                              tz.TZDateTime.now(kuwaitTimezoneLocation).day,
                            ),
                            dateLabelText: 'Date',
                            decoration: InputDecoration(
                              suffixIcon: Padding(
                                padding: marginHorizontalBasedOnLanguage(11.w),
                                child: Iconify(
                                  Ic.twotone_date_range,
                                  size: 27,
                                  color: ThemeController.to.getIsDarkMode
                                      ? bottomBarItemColorDarkTheme
                                      : mainColor,
                                ),
                              ),
                              suffixIconConstraints:
                                  BoxConstraints(maxWidth: 27.w, maxHeight: 27.h),
                              fillColor: ThemeController.to.getIsDarkMode
                                  ? containerColorDarkTheme
                                  : containerColorLightTheme,
                              filled: true,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                                borderSide: BorderSide(
                                  color: strokeColor,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: BorderSide(
                                  color: ThemeController.to.getIsDarkMode
                                      ? greyColor.withOpacity(.39)
                                      : strokeColor,
                                  width: 1.0,
                                ),
                              ),
                              errorText: controller.toDateError.value.isEmpty
                                  ? null
                                  : controller.toDateError.value,
                            ),
                            onChanged: (val) => controller.validateToDate(),
                            onSaved: (val) => print(val),
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeController.to.getIsDarkMode
                                  ? unselectedBottomBarItemColorDarkTheme
                                  : unselectedBottomBarItemColorLightTheme,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              ),
              SizedBox(height: 30.h),
              Container(
                margin: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 10.h),
                child: TextButton(
                  onPressed: controller.onSearchButtonClick,
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: ThemeController.to.getIsDarkMode
                        ? mainColorDarkTheme
                        : mainColor,
                  ),
                  child: Text(
                    "search".tr,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ReportSammery extends GetView<ReportController> {
  const ReportSammery({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: 25.w,
        right: 25.w,
        top: 10.h,
      ),
      width: Get.width - 50.w,
      // height: 300,
      decoration: BoxDecoration(
        color: ThemeController.to.getIsDarkMode
            ? containerColorDarkTheme
            : containerColorLightTheme,
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: [
          BoxShadow(
            color: !ThemeController.to.getIsDarkMode
                ? Colors.black.withOpacity(0.2)
                : Colors.grey.withOpacity(0.2),
            blurRadius: 1,
            offset: Offset(1, 2),
            
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Obx(
                () => Container(
                  width: 80.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: controller.homeController.walletColor().value,
                    borderRadius: BorderRadius.only(
                      topRight: Get.locale?.languageCode.compareTo('ar') == 0
                          ? Radius.circular(25.r)
                          : Radius.circular(0.r),
                      topLeft: Get.locale?.languageCode.compareTo('en') == 0
                          ? Radius.circular(25.r)
                          : Radius.circular(0.r),
                      bottomLeft: Get.locale?.languageCode.compareTo('ar') == 0
                          ? Radius.circular(25.r)
                          : Radius.circular(0.r),
                      bottomRight: Get.locale?.languageCode.compareTo('en') == 0
                          ? Radius.circular(25.r)
                          : Radius.circular(0.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: !ThemeController.to.getIsDarkMode
                            ? Colors.black.withOpacity(0.2)
                            : Colors.grey.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 1,
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      Functions.getTranslateWallet(
                        lan: Get.locale?.languageCode ?? 'en',
                        arValue:
                            controller.homeController.getWalletname().value,
                      ),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  'wallet_performance'.tr,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 15.r,
                      backgroundColor: Colors.green[50],
                      child: Center(
                        child: Obx(
                          () => Icon(Icons.arrow_circle_up_outlined,
                              color:
                                  controller.homeController.walletColor().value,
                              size: 18.sp),
                        ),
                      ),
                    ),
                    // Text("deposits".tr,
                    //     style: TextStyle(
                    //       fontSize: 12.sp,
                    //       fontWeight: FontWeight.w500,
                    //       color: !ThemeController.to.getIsDarkMode
                    //           ? unselectedBottomBarItemColorDarkTheme
                    //           : unselectedBottomBarItemColorLightTheme,
                    //     )),
                    SizedBox(
                      width: 100.w,
                      child: Obx(
                        () => ColumnCardWidget(
                          title: "deposits".tr,
                          titleStyle: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: !ThemeController.to.getIsDarkMode
                                ? containerColorDarkTheme
                                : containerColorLightTheme,
                          ),
                          color: controller.homeController.walletColor().value,
                          value:
                              '${Functions.moneyFormat(controller.getTotalDeposits().toStringAsFixed(2))} ${Functions.getCurrency(controller.homeController.getUser())}',
                          isCenter: true,

                          // maxWidth: 10.w,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Obx(
                    () => Stack(
                      children: [
                        PieChart(
                          
                          dataMap: {
                            "Deposits": controller.getTotalDeposits(),
                            "Withdrawals": controller.getTotalWithdraws(),
                          },
                          // dataMap: {
                          //   "Deposits": 10,
                          //   "Withdrawals": 6,
                          // },
                          chartType: ChartType.ring,
                          baseChartColor: Colors.grey[50]!.withOpacity(0.15),
                          colorList: [
                            controller.homeController.walletColor().value,
                            Colors.grey
                          ],
                          chartValuesOptions: ChartValuesOptions(
                            showChartValuesInPercentage: false,
                            showChartValuesOutside: false,
                            showChartValueBackground: false,
                            showChartValues: false,
                          ),
                          chartRadius: 120,
                          initialAngleInDegree:
                              Get.locale?.languageCode.compareTo('ar') == 0
                                  ? 280
                                  : 20,
                          // totalValue: 10,
                          animationDuration: const Duration(milliseconds: 800),
                          legendOptions: LegendOptions(
                            showLegendsInRow: false,
                            showLegends: false,
                            legendPosition: LegendPosition.left,
                            legendShape: BoxShape.circle,
                            legendTextStyle: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeController.to.getIsDarkMode
                                  ? unselectedBottomBarItemColorDarkTheme
                                  : unselectedBottomBarItemColorLightTheme,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                                '%' +
                                    Functions.formatPercent(
                                        controller.getInvestmentPercent() < 0
                                            ? (controller.getInvestmentPercent() *
                                                -1.0)
                                            : controller.getInvestmentPercent()),
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.bold,
                                  color: controller.getInvestmentDifference() == 0
                                      ? Colors.grey
                                      : controller.getIfInvestmentPositive()
                                          ? activeTextColor
                                          : Colors.green,
                                ),
                              ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 15.r,
                      backgroundColor: Colors.grey[200],
                      child: Center(
                        child: Icon(Icons.arrow_circle_down_outlined,
                            color: Colors.grey, size: 18.sp),
                      ),
                    ),
                    SizedBox(
                      width: 100.w,
                      child: Obx(
                        () => ColumnCardWidget(
                          title: "withdraws".tr,
                          titleStyle: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                          color: Colors.grey,
                          value:
                              '${Functions.moneyFormat(controller.getTotalWithdraws().toStringAsFixed(2))} ${Functions.getCurrency(controller.homeController.getUser())}',
                          isCenter: true,

                          // maxWidth: 10.w,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Obx(
                    () => ColumnCardWidget(
                      title:
                          '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(controller.getStartInvestment().toStringAsFixed(2))}',
                      titleStyle: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor
                            : containerColorDarkTheme,
                      ),
                      color: !ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : greyColor,
                      value: "from".tr +
                          ' ' +
                          controller.fromTextEditingController.value.text,
                      isCenter: false,
                      textValueSize: 11.sp,
                      isValueBold: false,
                    ),
                  ),
                ),
                Expanded(
                  child: Obx(
                    () => ColumnCardWidget(
                      title:
                          '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(controller.getEndInvestment().toStringAsFixed(2))}',
                      titleStyle: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor
                            : containerColorDarkTheme,
                      ),
                      color: !ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : greyColor,
                      textValueSize: 11.sp,
                      value: "to".tr +
                          ' ' +
                          controller.toTextEditingController.value.text,
                      isRight: true,
                      isValueBold: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
