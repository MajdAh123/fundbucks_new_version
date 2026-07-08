import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/edit_profile_controller.dart';

class BankDetailsInfoWidget extends GetView<EditProfileController> {
  const BankDetailsInfoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      key: GlobalObjectKey('uni'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(right: 17.w, left: 16.w, top: 15.h),
          child: Text(
            'banking_details'.tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: ThemeController.to.getIsDarkMode
                  ? bottomBarItemColorDarkTheme
                  : mainColor,
              //fontFamily: FontFamily.inter,
              fontSize: 15.sp,
            ),
          ),
        ),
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
                controller: controller.bankNameTextEditController.value,
                focusNode: controller.focusNodes[6],
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                validator: (value) {
                  if ((value == null || value.isEmpty) &&
                      controller.getIsBankingRequired()) {
                    return 'required_field'.trParams({
                      'name': 'bank_name'.tr,
                    });
                  }
                  if (value != null) {
                    if (value.isNotEmpty) {
                      if (RegExp(r'[\u0621-\u064A]', unicode: true)
                          .hasMatch(value)) {
                        return 'just_english_characters'.trParams({
                          'name': 'bank_name'.tr,
                        });
                      }
                    }
                    if (value.contains(new RegExp(r'[0-9]'))) {
                      return 'no_numbers_in_field'.tr;
                    }
                  }
                  return null;
                },
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  filled: controller.focusNodes[6].hasFocus ? true : false,
                  fillColor: ThemeController.to.getIsDarkMode
                      ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                      : mainColor.withOpacity(0.1),
                  label: Row(
                    children: [
                      Text(
                        'bank_name'.tr,
                        style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.edit,
                          color: controller.focusNodes[6].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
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
                style: TextStyle(
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                cursorColor: mainColor,
                controller:
                    controller.bankAccountNumberTextEditController.value,
                focusNode: controller.focusNodes[7],
                validator: (value) {
                  // if (value != null && value.length > 0) {
                  //   return null;
                  // }
                  if ((value == null || value.isEmpty) &&
                      controller.getIsBankingRequired()) {
                    return 'required_field'.trParams({
                      'name': 'bank_account_number'.tr,
                    });
                  }
                  if (value != null) {
                    if (value.isNotEmpty) {
                      if (!RegExp(r"^[0-9]+$").hasMatch(value)) {
                        return 'just_numbers'.tr;
                      }
                    }
                    return null;
                  }

                  return null;
                },
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelStyle: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  filled: controller.focusNodes[7].hasFocus ? true : false,
                  fillColor: ThemeController.to.getIsDarkMode
                      ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                      : mainColor.withOpacity(0.1),
                  label: Row(
                    children: [
                      Text(
                        'bank_account_number'.tr,
                        style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.edit,
                          color: controller.focusNodes[7].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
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
                controller: controller.bankAccountNameTextEditController.value,
                autovalidateMode: AutovalidateMode.disabled,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                validator: (value) {
                  if ((value == null || value.isEmpty) &&
                      controller.getIsBankingRequired()) {
                    return 'required_field'.trParams({
                      'name': 'bank_account_name'.tr,
                    });
                  }
                  if (value != null) {
                    if (value.isNotEmpty) {
                      if (RegExp(r'[\u0621-\u064A]', unicode: true)
                          .hasMatch(value)) {
                        return 'just_english_characters'.trParams({
                          'name': 'bank_account_name'.tr,
                        });
                      }
                    }
                    if (value.contains(new RegExp(r'[0-9]'))) {
                      return 'no_numbers_in_field'.tr;
                    }
                  }
                  return null;
                },
                focusNode: controller.focusNodes[8],
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  filled: controller.focusNodes[8].hasFocus ? true : false,
                  fillColor: ThemeController.to.getIsDarkMode
                      ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                      : mainColor.withOpacity(0.1),
                  label: Row(
                    children: [
                      Text(
                        'bank_account_name'.tr,
                        style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.edit,
                          color: controller.focusNodes[8].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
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
                controller: controller.bankIbanNumberTextEditController.value,
                focusNode: controller.focusNodes[9],
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                validator: (value) {
                  if ((value == null || value.isEmpty) &&
                      controller.getIsBankingRequired()) {
                    return 'required_field'.trParams({
                      'name': 'iban'.tr,
                    });
                  }
                  if (value != null) {
                    if (value.isNotEmpty) {
                      if (RegExp(r'[\u0621-\u064A]', unicode: true)
                          .hasMatch(value)) {
                        return 'just_english_characters'.trParams({
                          'name': 'bank_account_name'.tr,
                        });
                      }
                    }
                  }
                  return null;
                },
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  filled: controller.focusNodes[9].hasFocus ? true : false,
                  fillColor: ThemeController.to.getIsDarkMode
                      ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                      : mainColor.withOpacity(0.1),
                  label: Row(
                    children: [
                      Text(
                        'iban'.tr,
                        style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.edit,
                          color: controller.focusNodes[9].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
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
                controller: controller.swiftCodeTextEditController.value,
                focusNode: controller.focusNodes[10],
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                validator: (value) {
                  if ((value == null || value.isEmpty) &&
                      controller.getIsBankingRequired()) {
                    return 'required_field'.trParams({
                      'name': 'swift_code'.tr,
                    });
                  }
                  if (value != null) {
                    if (value.isNotEmpty) {
                      if (RegExp(r'[\u0621-\u064A]', unicode: true)
                          .hasMatch(value)) {
                        return 'just_english_characters'.trParams({
                          'name': 'bank_account_name'.tr,
                        });
                      }
                    }
                  }
                  return null;
                },
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  filled: controller.focusNodes[9].hasFocus ? true : false,
                  fillColor: ThemeController.to.getIsDarkMode
                      ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                      : mainColor.withOpacity(0.1),
                  label: Row(
                    children: [
                      Text(
                        'swift_code'.tr,
                        style: TextStyle(
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.edit,
                          color: controller.focusNodes[10].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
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
            ],
          ),
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}
