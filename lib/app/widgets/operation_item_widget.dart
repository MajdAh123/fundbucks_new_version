import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fundbucks/app/utils/utils.dart';
import 'package:get/get.dart';

class OperationItemWidget extends StatelessWidget {
  final String fullname;
  final String? bankAccountNumber;
  final String amount;
  final String date;
  final bool isWithdrwa;
  final int status;
  final String? trx;

  const OperationItemWidget(
      {Key? key,
      required this.fullname,
      required this.bankAccountNumber,
      required this.amount,
      required this.date,
      this.isWithdrwa = false,
      this.status = 1,
      this.trx})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 343.w,
        // height: 70,
        margin: EdgeInsets.only(bottom: 17.h,left: 1.5.w, right: 1.5.w,),
        padding:
            EdgeInsets.only(left: 11.w, right: 11.w, top: 10.h, bottom: 11.h),
        decoration: BoxDecoration(
           color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                                    color: !ThemeController.to.getIsDarkMode
                                        ? Colors.black.withOpacity(0.1)
                                        : Colors.grey.withOpacity(0.6),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                      ]
            // color: ThemeController.to.getIsDarkMode
            //     ? containerColorDarkTheme
            //     : containerColorLightTheme,
            // borderRadius: BorderRadius.circular(12),
            // border: Border.all(color: Colors.grey[400]!)
            ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(
                //   fullname,
                //   style: TextStyle(
                //     fontSize: 13.sp,
                //     //fontFamily: FontFamily.inter,
                //     fontWeight: FontWeight.w600,
                //     color: ThemeController.to.getIsDarkMode
                //         ? containerColorLightTheme
                //         : Colors.black,
                //   ),
                // ),
                Text(
                  amount,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontSize: 13.sp,
                    //fontFamily: FontFamily.inter,
                    fontWeight: FontWeight.w600,
                    color: isWithdrwa
                        ? orangeColor
                        : ThemeController.to.getIsDarkMode
                            ? containerColorLightTheme
                            : Colors.black,
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w,),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25.r),
                      color: [
                      ThemeController.to.getIsDarkMode?  const Color.fromARGB(73, 50, 99, 51):  Colors.green.withOpacity(.6),
                     ThemeController.to.getIsDarkMode? const Color.fromARGB(65, 203, 189, 63):  Colors.yellow.withOpacity(.6),
                      
                    ThemeController.to.getIsDarkMode?const Color.fromARGB(107, 139, 41, 34):    Colors.red.withOpacity(.6)
                      ][ status -1]),
                  child: Center(
                    child: Padding(
                      padding:  EdgeInsets.only(top: 6.h,bottom: 3.h),
                      child: Text(
                        [
                          "approved",
                          "proccess",
                          "reeject"
                        ][ status-1 ]
                            .tr,
                        style: TextStyle(
                            fontSize: 10.sp,
                            // height: 1,
                            color: [
                           ThemeController.to.getIsDarkMode?    Colors.greenAccent:Colors.green[900],
                                                    ThemeController.to.getIsDarkMode?    Colors.yellowAccent:Colors.yellow[900],
                             
                              Colors.red[900]
                            ][ status -1],
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: isWithdrwa ? 15.h : 3.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(
                //   Functions.maskString(bankAccountNumber),
                //   style: TextStyle(
                //     fontSize: 12.sp,
                //     //fontFamily: FontFamily.inter,
                //     fontWeight: FontWeight.w500,
                //     color: ThemeController.to.getIsDarkMode
                //         ? unselectedBottomBarItemColorDarkTheme
                //         : textFieldColor,
                //   ),
                // ),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12.sp,
                    //fontFamily: FontFamily.inter,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : textFieldColor,
                  ),
                ),
                isWithdrwa
                    ? Text(
                        trx ?? "",
                        style: TextStyle(
                          fontSize: 12.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : textFieldColor,
                        ),
                      )
                    : SizedBox(),
              ],
            ),
            SizedBox(
              height: isWithdrwa ? 0.h : 3.h,
            ),
            isWithdrwa
                ? SizedBox()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.circle,
                            color: mainColor,
                            size: 10,
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text(
                            "تحويل بنكي",
                            style: TextStyle(
                              fontSize: 11.sp,
                              //fontFamily: FontFamily.inter,
                              fontWeight: FontWeight.w500,
                              color: ThemeController.to.getIsDarkMode
                                  ? containerColorLightTheme
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        trx ?? "",
                        style: TextStyle(
                          fontSize: 12.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : textFieldColor,
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
