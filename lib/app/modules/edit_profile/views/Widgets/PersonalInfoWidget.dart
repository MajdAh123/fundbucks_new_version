import 'package:fundbucks/app/modules/edit_profile/controllers/edit_profile_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:fundbucks/generated/fonts.gen.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../countriesPage.dart';
import '../showImage.dart';

class PersonalInfoWidget extends GetView<EditProfileController> {
  const PersonalInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   margin: EdgeInsets.only(right: 17.w, left: 16.w, top: 15.h),
        //   child: Text(
        //     'personal_information'.tr,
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
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.firstNameTextEditController.value,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      validator: (value) {
                        if (value != null) {
                          if (value.isNotEmpty) {
                            if (value.contains(new RegExp(r'[0-9]'))) {
                              return 'no_numbers_in_field'.tr;
                            }
                          }
                        }
                        if (value?.isEmpty ?? true) {
                          return 'required_field'.trParams({
                            'name': 'first_name'.tr,
                          });
                        }
                        return null;
                      },
                      cursorColor: mainColor,
                      focusNode: controller.focusNodes[2],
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
                        filled:
                            controller.focusNodes[2].hasFocus ? true : false,
                        fillColor: ThemeController.to.getIsDarkMode
                            ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                            : mainColor.withOpacity(0.1),
                        label: Row(
                          children: [
                            Text('first_name'.tr),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.focusNodes[2].hasFocus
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
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: TextFormField(
                      cursorColor: mainColor,
                      controller: controller.lastNameTextEditController.value,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      validator: (value) {
                        if (value != null) {
                          if (value.isNotEmpty) {
                            if (value.contains(new RegExp(r'[0-9]'))) {
                              return 'no_numbers_in_field'.tr;
                            }
                          }
                        }
                        if (value?.isEmpty ?? true) {
                          return 'required_field'.trParams({
                            'name': 'last_name'.tr,
                          });
                        }
                        return null;
                      },
                      focusNode: controller.focusNodes[3],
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
                        filled:
                            controller.focusNodes[3].hasFocus ? true : false,
                        fillColor: ThemeController.to.getIsDarkMode
                            ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                            : mainColor.withOpacity(0.1),
                        label: Row(
                          children: [
                            Text('last_name'.tr),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.focusNodes[3].hasFocus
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
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: 12,
                      ),
                      Container(
                        // height: 52.h,
                        margin: EdgeInsets.only(top: 2),
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        decoration: BoxDecoration(
                          
                          border: Border.all(
                            color: ThemeController.to.getIsDarkMode
                                ? greyColor.withOpacity(.39)
                                : strokeColor,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButtonFormField<String>(
                            dropdownColor: ThemeController.to.getIsDarkMode
                                ? containerColorDarkTheme
                                : containerColorLightTheme,
                            value: controller.getGenderSelect(),
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return 'required_field'.trParams({
                                  'name': 'gender'.tr,
                                });
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              constraints: BoxConstraints(minHeight: 52.h),
                              enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                              errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(width: 1)),
                              focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(width: 1)),
                            ),
                            icon: Icon(Icons.keyboard_arrow_down_outlined),
                            hint: Text(
                              'gender'.tr,
                              style: TextStyle(
                                fontFamily:
                                    Get.locale?.languageCode.compareTo('ar') ==
                                            0
                                        ? FontFamily.tajawal
                                        : FontFamily.inter,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: ThemeController.to.getIsDarkMode
                                    ? unselectedBottomBarItemColorDarkTheme
                                    : textFieldColor,
                              ),
                            ),
                            style: TextStyle(
                              //fontFamily: FontFamily.inter,
                              fontFamily:
                                  Get.locale?.languageCode.compareTo('ar') == 0
                                      ? FontFamily.tajawal
                                      : FontFamily.inter,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeController.to.getIsDarkMode
                                  ? unselectedBottomBarItemColorDarkTheme
                                  : textColor,
                            ),
                            isDense: true,
                            isExpanded: true,
                            items: [
                              DropdownMenuItem(
                                  child: Text("male".tr), value: "male"),
                              DropdownMenuItem(
                                  child: Text("female".tr), value: "female"),
                            ],
                            onChanged: controller.setGenderSelect,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 5,
                    left: 5,
                    child: Container(
                      color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme,
                      height: 12,
                      width: MediaQuery.of(context).size.width * 0.8,
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        // mainAxisAlignment:
                        // MainAxisAlignment.center,
                        // mainAxisSize: MainAxisSize.max,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 40,),
                              Text(
                                'gander'.tr,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: ThemeController.to.getIsDarkMode
                                      ? unselectedBottomBarItemColorDarkTheme
                                      : unselectedBottomBarItemColorLightTheme,
                                ),
                              ),
                            ],
                          ),
                        
                          IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {},
                            icon: Icon(
                              Icons.edit,
                              color: controller.focusNodes[3].hasFocus
                                  ? mainColor
                                  : Colors.grey,
                              size: 12,
                            ),
                          ),
                          // Expanded(child: child)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 28.h),
              Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: 0,
                      ),
                      Obx(
                        () => Container(
                            width: 400,
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: controller.natioalityRequired.isTrue
                                    ? Colors.amber
                                    : ThemeController.to.getIsDarkMode
                                        ? greyColor.withOpacity(.39)
                                        : strokeColor,
                              ),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: InkWell(
                              onTap: () {
                                Get.to(() => CountriesPage());
                              },
                              child: SizedBox(
                                  width: 400,
                                  height: 55,
                                  child: GetBuilder<EditProfileController>(
                                    builder: (cont) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            cont.nationalTextEditController
                                                .value.text,
                                            style: TextStyle(
                                              color: ThemeController
                                                      .to.getIsDarkMode
                                                  ? unselectedBottomBarItemColorDarkTheme
                                                  : unselectedBottomBarItemColorLightTheme,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color:
                                                cont.natioalityRequired.isTrue
                                                    ? Colors.amber
                                                    : Colors.black,
                                          ),
                                        ],
                                      );
                                    }
                                  )),
                            )),
                      ),
                    ],
                  ),
                  Obx(
                    () => Positioned(
                      top: -0,
                      left: 5,
                      child: Container(
                        color: ThemeController.to.getIsDarkMode
                            ? containerColorDarkTheme
                            : containerColorLightTheme,
                        height: 12,
                        width: MediaQuery.of(context).size.width * 0.8,
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Row(
                          // mainAxisAlignment:
                          // MainAxisAlignment.center,
                          // mainAxisSize: MainAxisSize.max,
                          children: [
                            SizedBox(width: 40,),
                            Text(
                              'nationalty'.tr,
                              style: TextStyle(
                                fontSize: 10,
                                color: controller.natioalityRequired.isTrue
                                    ? Colors.amber
                                    : ThemeController.to.getIsDarkMode
                                        ? unselectedBottomBarItemColorDarkTheme
                                        : unselectedBottomBarItemColorLightTheme,
                              ),
                            ),
                            IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.natioalityRequired.isTrue
                                    ? Colors.amber
                                    : controller.focusNodes[3].hasFocus
                                        ? mainColor
                                        : Colors.grey,
                                size: 12,
                              ),
                            ),
                            // Expanded(child: child)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 28.h),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      cursorColor: mainColor,
                      controller: controller.passportTextEditController.value,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          controller.switchVisiblillty(3);
                          return 'required_field'.trParams({
                            'name': 'passport_number'.tr,
                          });
                        }
                        return null;
                      },
                      focusNode: controller.focusNodes[4],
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
                        filled:
                            controller.focusNodes[4].hasFocus ? true : false,
                        fillColor: ThemeController.to.getIsDarkMode
                            ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                            : mainColor.withOpacity(0.1),
                        hintText: 'passport_number'.tr,
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        label: Row(
                          children: [
                            Text('passport_number'.tr),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.focusNodes[4].hasFocus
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
                            color: controller.passport_status.value == 0
                                ? Colors.amber
                                : strokeColor,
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
                          fontSize: 12.sp,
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
                  SizedBox(
                    width: 10,
                  ),
                  Obx(() => controller.passport_status.value == 2
                      ? GestureDetector(
                          onTap: () {
                            print(controller.getTextValue(controller
                                .passportTextEditController.value.text));
                            print(
                                controller.homeController.getUser()!.passport);
                          },
                          child: Icon(
                            Icons.verified,
                            color: successColor,
                          ),
                        )
                      : SizedBox())
                ],
              ),
              PassPortHandleWidget(),
              SizedBox(height: 28.h),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.countryTextEditController.value,
                      cursorColor: mainColor,
                      readOnly: true,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      focusNode: FocusScopeNode(canRequestFocus: false),
                      onTap: () async {
                        controller.showCountryModal();
                      },
                      decoration: InputDecoration(
                        errorMaxLines: 2,
                        hintText: 'country'.tr,
                        labelStyle: TextStyle(
                          //fontFamily: FontFamily.inter,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.grey
                              : unselectedBottomBarItemColorLightTheme,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        label: Row(
                          children: [
                            Text('country'.tr),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.focusNodes[0].hasFocus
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
                          fontSize: 12.sp,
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
                  SizedBox(width: 5.w),
                  Expanded(
                    child: TextFormField(
                      cursorColor: mainColor,
                      controller: controller.cityTextEditController.value,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'required_field'.trParams({
                            'name': 'city'.tr,
                          });
                        }
                        return null;
                      },
                      focusNode: controller.focusNodes[5],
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
                        filled:
                            controller.focusNodes[5].hasFocus ? true : false,
                        fillColor: ThemeController.to.getIsDarkMode
                            ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                            : mainColor.withOpacity(0.1),
                        hintText: 'city'.tr,
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        label: Row(
                          children: [
                            Text('city'.tr),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.edit,
                                color: controller.focusNodes[4].hasFocus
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
                          fontSize: 12.sp,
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
                ],
              ),
              SizedBox(height: 14.h),
              TextFormField(
                controller: controller.phoneNumberController.value,
                autovalidateMode: AutovalidateMode.disabled,
                keyboardType: TextInputType.phone,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'required_field'.trParams({
                      'name': 'phone_number'.tr,
                    });
                  }
                  // if (Functions.isMobileNumberValid(
                  //     controller.countryDialCode.value + (value ?? ''))) {
                  //   return 'invalid_phone_number'.tr;
                  // }
                  return null;
                },
                cursorColor: mainColor,
                decoration: InputDecoration(
                  label: Row(
                    children: [
                      Text(
                        'phone_number'.tr,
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
                          color: controller.focusNodes[3].hasFocus
                              ? mainColor
                              : Colors.grey,
                          size: 17,
                        ),
                      ),
                    ],
                  ),
                  errorMaxLines: 2,
                  hintText: 'phone_number'.tr,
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
                    fontSize: 12.sp,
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
        // SizedBox(height: 40.h),

        SizedBox(height: 14.h),
      ],
    );
  }
}

class PassPortHandleWidget extends GetView<EditProfileController> {
  const PassPortHandleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      // controller.passport_status.value = 5;
      return Column(
        children: [
          [2, 4].contains(controller.passport_status.value)
              ? SizedBox()
              : SizedBox(height: 28.h),
          [2, 4].contains(controller.passport_status.value)
              ? SizedBox()
              : Obx(() =>

                  // SizedBox(
                  //   width: Get.width,
                  //   child: DottedBorder(
                  //     borderType: BorderType.RRect,
                  //     color: Colors.amber[700]!,
                  //     radius: Radius.circular(10),
                  //     padding: EdgeInsets.symmetric(
                  //         vertical: 10.h, horizontal: 20.w),
                  //     child: SizedBox(
                  //       width: Get.width,
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.center,
                  //         mainAxisAlignment: MainAxisAlignment.center,
                  //         children: [
                  //           // Icon(Icons.cloud_upload )
                  //           Image.asset(
                  //             "assets/images/png/upload.png",
                  //             color: Colors.amber[700],
                  //           ),
                  //           // SizedBox(
                  //           //   height: 5.h,
                  //           // ),
                  //           Text(
                  //             "click_here_to_upload_passport".tr,
                  //             style: TextStyle(
                  //               color: Colors.grey[600],
                  //               fontSize: 9.sp,
                  //             ),
                  //           ),
                  //           SizedBox(
                  //             height: 5.h,
                  //           ),

                  //           controller.getFilePass().path.isEmpty
                  //               ? ElevatedButton(
                  //                   style: ButtonStyle(
                  //                       backgroundColor:
                  //                           MaterialStateColor.resolveWith(
                  //                               (states) => Colors.amber[700]!),
                  //                       shape:
                  //                           MaterialStateProperty.resolveWith(
                  //                         (states) => RoundedRectangleBorder(
                  //                           borderRadius:
                  //                               BorderRadius.circular(8),
                  //                         ),
                  //                       )),
                  //                   onPressed: () {},
                  //                   child: Text(
                  //                     "upload_passport".tr,
                  //                     style: TextStyle(color: Colors.white),
                  //                   ))
                  //               : GestureDetector(
                  //                   onTap: () => Get.to(() => ShowImage(
                  //                       isfile: true,
                  //                       imagePath:
                  //                           controller.getFilePass().path)),
                  //                   child: Container(
                  //                     width: 80,
                  //                     height: 80,
                  //                     decoration: BoxDecoration(
                  //                         borderRadius:
                  //                             BorderRadius.circular(15),
                  //                         image: DecorationImage(
                  //                             image: FileImage(
                  //                                 controller.getFilePass()),
                  //                             fit: BoxFit.fill)),
                  //                   ),
                  //                 )
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  // ),

                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        controller.passport_status.value == 0
                            ? GestureDetector(
                                onTap: () => controller
                                        .passportTextEditController
                                        .value
                                        .text
                                        .isEmpty
                                    ? controller.focusNodes[4].requestFocus()
                                    : controller.showImageSelectionPass(),
                                child: DottedBorder(
                                  // options: CircularDottedBorderOptions(
                                  //   color: 
                                  // ),
                                  // color: controller.passport_status.value == 3
                                  //     ? Colors.red[700]!
                                  //     : controller.passport_status.value == 0
                                  //         ? inActiveTextColor
                                  //         : controller.homeController
                                  //                     .getUser()!
                                  //                     .passport_required ==
                                  //                 0
                                  //             ? Colors.transparent
                                  //             : inActiveTextColor,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15, horizontal: 20),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.upload_file_outlined,
                                          color: controller.homeController
                                                      .getUser()!
                                                      .passport_required ==
                                                  0
                                              ? ThemeController.to.getIsDarkMode
                                                  ? unselectedBottomBarItemColorDarkTheme
                                                  : unselectedBottomBarItemColorLightTheme
                                              : inActiveTextColor,
                                          size: 15,
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          "upload_passport".tr,
                                          style: TextStyle(
                                            color: controller.homeController
                                                        .getUser()!
                                                        .passport_required ==
                                                    0
                                                ? ThemeController
                                                        .to.getIsDarkMode
                                                    ? unselectedBottomBarItemColorDarkTheme
                                                    : unselectedBottomBarItemColorLightTheme
                                                : inActiveTextColor,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : controller.passport_status.value == 1
                                ? DottedBorder(
                                    // color: inActiveTextColor,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15, horizontal: 20),
                                      child: Text(
                                        "processing_passport".tr,
                                        style:
                                            TextStyle(color: inActiveTextColor),
                                      ),
                                    ),
                                  )
                                : controller.passport_status.value == 3
                                    ? DottedBorder(
                                        // color: Colors.red[700]!,
                                        child: TextButton(
                                            onPressed: () => controller
                                                    .passportTextEditController
                                                    .value
                                                    .text
                                                    .isEmpty
                                                ? controller.focusNodes[4]
                                                    .requestFocus()
                                                : controller
                                                    .showImageSelectionPass(),
                                            child: Text(
                                              "rejected_passport".tr,
                                              style: TextStyle(
                                                  color: Colors.red[700],
                                                  fontWeight: FontWeight.w700),
                                            )),
                                      )
                                    : SizedBox(),
                        controller.getFilePass().path.isEmpty
                            ? controller.passport_image.value ==
                                    EndPoints.passPortPath
                                ? TextImageExaption(controller)
                                : controller.passport_status.value == 0
                                    ? TextImageExaption(controller)
                                    : controller
                                            .sizeOfImageExaption.value.isEmpty
                                        ? GestureDetector(
                                            onTap: () => Get.to(() => ShowImage(
                                                isfile: false,
                                                imagePath: controller
                                                    .passport_image.value)),
                                            child: Container(
                                              width: 80,
                                              height: 80,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  image: DecorationImage(
                                                      image: NetworkImage(
                                                          controller
                                                              .passport_image
                                                              .value),
                                                      fit: BoxFit.fill)),
                                            ),
                                          )
                                        : TextImageExaption(controller)

                            //  Image.network(
                            //     controller
                            //         .passport_image.value,

                            //     fit: BoxFit.cover)
                            : controller.sizeOfImageExaption.value.isEmpty
                                ? GestureDetector(
                                    onTap: () => Get.to(() => ShowImage(
                                        isfile: true,
                                        imagePath:
                                            controller.getFilePass().path)),
                                    child: Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          image: DecorationImage(
                                              image: FileImage(
                                                  controller.getFilePass()),
                                              fit: BoxFit.fill)),
                                    ),
                                  )
                                : TextImageExaption(controller)
                      ])),

          // //  Image.file(
          // //     controller.getFilePass(),
          // //     width: 80,
          // //     height: 80,
          // //     fit: BoxFit.cover,
          //   ),
          //   ],
          // )
          // ),
        ],
      );
    });
  }

  Expanded TextImageExaption(EditProfileController controller) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          controller.sizeOfImageExaption.value,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
