import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../theme_controller.dart';
import '../../controllers/edit_profile_controller.dart';

class PortfolioInfoWidget extends GetView<EditProfileController> {
  const PortfolioInfoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   margin: EdgeInsets.only(right: 17.w, left: 16.w, top: 15.h),
        //   child: Text(
        //     'portfolio'.tr,
        //     style: TextStyle(
        //       fontWeight: FontWeight.bold,
        //       color: ThemeController.to.getIsDarkMode
        //           ? bottomBarItemColorDarkTheme
        //           : mainColor,
        //       //fontFamily: FontFamily.inter,
        //       fontSize: 15.sp,
        //     ),
        //   ),
        // ),
        SizedBox(height: 15.h),
        Container(
          margin: EdgeInsets.only(right: 17.w, left: 16.w),
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            color: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                cursorColor: mainColor,
                readOnly: true,
                initialValue: controller.getPortfolioName(),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'portfolio'.tr,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  hintStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: strokeColor,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              MediaQuery.removePadding(
                context: context,
                removeBottom: true,
                removeTop: true,
                child: Scrollbar(
                  // controller: controller.scrollController,
                  // thumbVisibility: true,
                  // thumbColor: mainColor,
                  thickness: 3.w,
                  radius: Radius.circular(8.r),
                  interactive: true,
                  child: TextFormField(
                    cursorColor: mainColor,
                    readOnly: true,
                    maxLines: 8,
                    style: TextStyle(
                      color: softGreyColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.justify,
                    initialValue: controller.getPortfolioDescription(),
                    decoration: InputDecoration(
                      errorMaxLines: 2,
                      labelText: 'details'.tr,
                      labelStyle: TextStyle(
                        //fontFamily: FontFamily.inter,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? Colors.grey
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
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
                      hintStyle: TextStyle(
                        //fontFamily: FontFamily.inter,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(
                          color: strokeColor,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              TextFormField(
                cursorColor: mainColor,
                readOnly: true,
                initialValue: controller.getPortfolioInterestType(),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'plan'.tr,
                  labelStyle: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  hintStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: strokeColor,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              TextFormField(
                cursorColor: mainColor,
                initialValue: controller.getPortfolioWithdrawDays(),
                readOnly: true,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'income'.tr,
                  labelStyle: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  hintStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: strokeColor,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              TextFormField(
                cursorColor: mainColor,
                readOnly: true,
                initialValue: controller.getPortfolioInterestPercent(),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'expected_return'.tr,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: strokeColor,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              TextFormField(
                cursorColor: mainColor,
                initialValue: controller.getCurrency(),
                readOnly: true,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'currency'.tr,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  hintStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: strokeColor,
                      width: 1.0,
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
