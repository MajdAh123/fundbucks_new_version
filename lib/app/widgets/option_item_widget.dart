import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fundbucks/generated/fonts.gen.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class OptionItemWidget extends StatelessWidget {
  final String title;
  final Color textColor;
  final VoidCallback onTap;
  final bool isLastItem;
  final bool haveIcon;
  final Iconify? icon;
  final iswarning;
  final bool backgroundIcon;
  const OptionItemWidget(
      {Key? key,
      required this.title,
      this.textColor = const Color(0xFF515151),
      required this.onTap,
      this.isLastItem = false,
      this.haveIcon = false,
      this.icon = null,
      this.iswarning = false,
      this.backgroundIcon = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(
            bottom: isLastItem ? 2.h : 14.h, right: 10.w, left: 10.w),
        padding: EdgeInsets.fromLTRB(17.w, 18.h, 16.w, 18.h),
        decoration: BoxDecoration(
            color: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
            borderRadius: BorderRadius.circular(15),
            // border: Border.all(
            //     // bottom: BorderSide(
            //     color: ThemeController.to.getIsDarkMode
            //         ? greyColor.withOpacity(.39)
            //         : strokeColor,
            //     width: 2),

            boxShadow: [
              BoxShadow(
                color: !ThemeController.to.getIsDarkMode
                    ? Colors.black.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.4),
                spreadRadius: 1,
                blurRadius: 5,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (haveIcon && backgroundIcon) ...[
                  Container(
                    width: 30.w,
                    height: 30.w,
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: mainColor.withOpacity(.1),
                    ),
                    child: icon!,
                  ),
                  SizedBox(width: 15.w),
                ],
                if (haveIcon && !backgroundIcon) ...[
                  // icon!,
                  Container( width: 30.w,
                    height: 30.w,
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: mainColor.withOpacity(.3),
                    ),
                    child: icon!,
                  ),
                  SizedBox(width: 15.w),
                ],
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                     fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : textColor,
                    //fontFamily: FontFamily.inter,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                iswarning
                    ? Icon(
                        CupertinoIcons.info_circle,
                        size: 18,
                        color: Colors.amber,
                      )
                    : SizedBox(),
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: ThemeController.to.getIsDarkMode
                      ? unselectedBottomBarItemColorDarkTheme
                      : softGreyColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
