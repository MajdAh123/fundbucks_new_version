import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/generated/generated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class LogoCardWidget extends StatelessWidget {
  final String? title;
  final String subTitle;
  final Widget content;
  final Widget? footer;
  final double cardHeight;
  final int? activeIndex;
  final void Function()? onBack;
  const LogoCardWidget(
      {Key? key,
      this.title,
      required this.subTitle,
      required this.content,
      this.footer,
      required this.cardHeight,
      this.activeIndex,
      this.onBack
      })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
     final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
    return SingleChildScrollView(
      child: Stack(
        children: [
          Container(
              height: 305.h,
              width: double.infinity,
              color: ThemeController.to.getIsDarkMode
                  ? mainColorDarkTheme
                  : mainColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:onBack==null?MainAxisAlignment.center: MainAxisAlignment.spaceBetween,
                    children: [
                      if(onBack!=null)
                    isAr ? SizedBox(width: 50,):IconButton(onPressed: (){
                        Get.back();
                       }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
                      Container(
                        width: 100,
                        height: 100,
                        margin: EdgeInsets.only(top: 35.h),
                        decoration: BoxDecoration(
                      
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black.withOpacity(0.1),
                            //     spreadRadius: 0,
                            //     blurRadius: 24,
                            //     offset: const Offset(0, 9),
                            //   ),
                            // ],
                            ),
                        child: ThemeController.to.getIsDarkMode
                            ? Assets.images.svg.logoDark.svg(
                                width: 150.w,
                                height: 150.h,
                                fit: BoxFit.contain,
                              )
                            : Assets.images.svg.logo.svg(
                                width: 150.w,
                                height: 150.h,
                                fit: BoxFit.contain,
                              ),
                      ),
                      if(onBack!=null)
                     isAr?  IconButton(onPressed: (){
                        Get.back();
                       }, icon: Icon(Icons.arrow_forward_ios,color: Colors.white,)):SizedBox(width: 50,),
                    ],
                  ),
                  if (title != null)
                    Center(
                      child: Container(
                        margin: EdgeInsets.only(top: 1.h),
                        child: Text(
                          title!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18.sp,
                            //fontFamily: FontFamily.inter,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  // if (subTitle != null)
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 1.h),
                      child: Text(
                        subTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  if (activeIndex != null)
                    AnimatedSmoothIndicator(
                      activeIndex: activeIndex!,
                      count: 3,
                      effect: WormEffect(
                          activeDotColor: Colors.white,
                          dotHeight: 15.h,
                          dotWidth: 15.w,
                          spacing: 12.w,
                          dotColor: Colors.white54),
                    )
                ],
              )),
          // if (title != null)

          Container(
            margin: EdgeInsets.fromLTRB(0.w, 250.h, 0.w, 0.h),
            // height: cardHeight,
            child: Material(
              borderRadius: BorderRadius.circular(30),
              // elevation: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: ThemeController.to.getIsDarkMode
                      ? containerColorDarkTheme
                      : containerColorLightTheme,
                  borderRadius: BorderRadius.circular(30),
                ),
                // elevation: 5,
                // // color: Colors.white,
                // // color: ,
                // shape: RoundedRectangleBorder(

                // ),
                child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children: [
                    // SizedBox(height: 70.h),
                    // Align(
                    //   alignment: Alignment.center,
                    //   child: Text(
                    //     subTitle,
                    //     style: TextStyle(
                    //       //fontFamily: FontFamily.inter,
                    //       fontSize: 18.sp,
                    //       fontWeight: FontWeight.w600,
                    //     ),
                    //     textAlign: TextAlign.center,
                    //   ),
                    // ),
                    content
                  ],
                ),
              ),
            ),
          ),
          // Center(
          //   child: Stack(
          //     children: [
          //       Container(
          //         margin: EdgeInsets.only(top: 138.h),
          //         // color: Colors.red,
          //         height: 150,
          //         width: 150,
          //         child: Center(
          //           child: Container(
          //             // margin: EdgeInsets.only(top: 138.h),
          //             height: 90,
          //             width: 90,
          //             decoration: BoxDecoration(
          //                 // color: Colors.amber,
          //                 borderRadius: BorderRadius.circular(100),
          //                 boxShadow: [
          //                   BoxShadow(
          //                       color: Colors.black45.withOpacity(0.3),
          //                       offset: Offset(5, 5),
          //                       blurRadius: 5,
          //                       spreadRadius: 2)
          //                 ]
          //                 // border: Border.all(width: 5, color: mainColor)),
          //                 ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // if (footer != null) ...[
          //   Positioned(
          //     bottom: 0,
          //     child: Container(
          //       margin: EdgeInsets.only(bottom: 50),
          //       child: Text('data'),
          //     ),
          //   ),
          // ]
        ],
      ),
    );
  }
}
