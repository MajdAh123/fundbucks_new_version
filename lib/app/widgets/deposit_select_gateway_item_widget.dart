import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';


class DepositSelectGatewayItemWidget extends StatelessWidget {
  final String? selected;
  final Function(String?) onClick;
  final String alias;
  final String title;
  final String desc;
  final Widget icon;
  final int id;
  final bool isActive;
  const DepositSelectGatewayItemWidget({
    Key? key,
    required this.selected,
    required this.onClick,
    required this.alias,
    required this.title,
    required this.desc,
    required this.icon,
    required this.id,
    this.isActive=true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 7.h),
      decoration: BoxDecoration(
        color:!isActive?Colors.grey[300]: selected?.compareTo(alias) == 0
            ? mainColor.withOpacity(.2)
            : ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected?.compareTo(alias) == 0
              ? (ThemeController.to.getIsDarkMode
                  ? mainColorDarkTheme
                  : mainColor)
              : (ThemeController.to.getIsDarkMode
                  ? unselectedBottomBarItemColorDarkTheme
                  : unselectedBottomBarItemColorLightTheme),
        ),
      ),
      child: Row(
        children: [
          // IconButton(
          //   onPressed: () {
          //     Get.toNamed('/gateway-detail', arguments: [
          //       id,
          //     ]);
          //   },
          //   icon: Icon(
          //     Icons.info_outline_rounded,
          //     color: selected?.compareTo(alias) == 0
          //         ? (ThemeController.to.getIsDarkMode
          //             ? bottomBarItemColorDarkTheme
          //             : mainColor)
          //         : (ThemeController.to.getIsDarkMode
          //             ? unselectedBottomBarItemColorDarkTheme
          //             : unselectedBottomBarItemColorLightTheme),
          //   ),
          // ),
          Expanded(
            child: InkWell(
              onTap: () => onClick(alias),
              child: Container(
                height: 52.h,
                width: 343.w,
                decoration: BoxDecoration(
                    // color: ThemeController.to.getIsDarkMode
                    //     ? containerColorDarkTheme
                    //     : Colors.red,
                    // borderRadius: BorderRadius.circular(8),
                    // border: Border.all(
                    //   color: selected?.compareTo(alias) == 0
                    //       ? (ThemeController.to.getIsDarkMode
                    //           ? mainColorDarkTheme
                    //           : mainColor)
                    //       : const Color.fromARGB(255, 218, 218, 218),
                    // ),
                    ),
                child: Row(
                  children: [
                    SizedBox(width: 8.w),
                    icon,
                    SizedBox(width: 10.9.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 13.sp,
                            //fontFamily: FontFamily.inter,
                            fontWeight: FontWeight.w500,
                            color:isActive? ThemeController.to.getIsDarkMode
                                ? unselectedBottomBarItemColorDarkTheme
                                : Colors.black:
                                
                                 Colors.black,
                          ),
                        ),
                        Text(
                        desc,
                          style: TextStyle(
                            fontSize: 10.sp,
                            //fontFamily: FontFamily.inter,
                            fontWeight: FontWeight.w500,
                            color:isActive? ThemeController.to.getIsDarkMode
                                ? unselectedBottomBarItemColorDarkTheme
                                : textFieldColor:Colors.black,
                                
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),
                    // SizedBox(width: 160.w),
                    // const Spacer(),
                // isActive? Radio(
                  
                //       value: alias,
                //       groupValue: selected,
                //       activeColor: Colors.red,
                //       onChanged: onClick,
                //     ):SizedBox(),
                    SizedBox(width: 5.w),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
