import 'package:fundbucks/app/modules/edit_profile/controllers/edit_profile_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileInfoWidget extends GetView<EditProfileController> {
  const ProfileInfoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   margin: EdgeInsets.only(right: 17.w, left: 16.w),
        //   child: Text(
        //     'profile'.tr,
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
        // SizedBox(height: 15.h),
        Container(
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
                cursorColor: ThemeController.to.getIsDarkMode
                    ? bottomBarItemColorDarkTheme
                    : mainColor,
                readOnly: true,
                initialValue: controller.getEmail(),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                decoration: InputDecoration(
                  errorMaxLines: 2,
                  labelText: 'email'.tr,
                  labelStyle: TextStyle(
                    //fontFamily: FontFamily.inter,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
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
                focusNode: controller.focusNodes[0],
                readOnly: true,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : unselectedBottomBarItemColorLightTheme,
                ),
                initialValue: controller.getUsername(),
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
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  labelText: 'username'.tr,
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
              Obx(
                () => TextFormField(
                  controller: controller.passwordTextEditController.value,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  validator: (value) {
                    if (value?.isNotEmpty ?? false) {
                      if (value!.length < 8) {
                        return 'min_size_field'.trParams({
                          'name': 'password'.tr,
                          'size': 8.toString(),
                        });
                      }
                      if (RegExp(r'[\u0621-\u064A]', unicode: true)
                          .hasMatch(value)) {
                        return 'just_english_characters'.trParams({
                          'name': 'password'.tr,
                        });
                      }
                    }
                    return null;
                  },
                  cursorColor: mainColor,
                  obscureText: controller.obscureText.value,
                  focusNode: controller.focusNodes[1],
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
                    hintText: '**********',
                    filled: controller.focusNodes[1].hasFocus ? true : false,
                    fillColor: ThemeController.to.getIsDarkMode
                        ? bottomBarItemColorDarkTheme.withOpacity(0.1)
                        : mainColor.withOpacity(0.1),
                    label: Row(
                      children: [
                        Text('password'.tr),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.edit,
                            color: controller.focusNodes[1].hasFocus
                                ? mainColor
                                : Colors.grey,
                            size: 17,
                          ),
                        ),
                      ],
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    suffixIcon: IconButton(
                      onPressed: () => controller.setObscureText(),
                      icon: Icon(
                        controller.obscureText.value
                            ? Icons.remove_red_eye_outlined
                            : Icons.visibility_off_outlined,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : eyeIconColor,
                        size: 20,
                      ),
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
        ),
      ],
    );
  }
}
