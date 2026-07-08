import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HeaderWidget extends GetView<AccountController> {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.only(top: 25.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Container(
                width: 375.w,
               
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HeaderColumnWidget(
                    //   title: '${"capital".tr}:',
                    //   value:
                    //       '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(controller.homeController.getUser()!.balance ?? '')}',
                    //   isRight: false,
                    //   textWidth: 15.sp,
                    // ),
                    // SizedBox(width: 10.w),
                    SizedBox(
                      width: 62.w,
                    ),
                    controller.homeController.getUser()!.avatar == null
                        ? SizedBox()
                        : Obx(
                            () => Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Functions.getwalletColor(
                                        controller.homeController.getActivePlan_id()),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              padding: EdgeInsets.all(2.r),
                              child: CircleAvatar(
                                radius: 28.r,
                                backgroundImage: NetworkImage(
                                  Functions.getUserAvatar(
                                    controller.homeController
                                            .getUser()!
                                            .avatar ??
                                        '',
                                  ),
                                ),
                              ),
                            ),
                          ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28.w,
                          height: 28.w,
                          // padding: EdgeInsets.symmetric(horizontal: 5.w),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            // color: Colors.white24,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          // child: Center(
                          //   child: Image.asset(
                          //     "assets/images/png/marketing.png",
                          //     width: 16.w,
                          //     height: 16.w,
                          //     fit: BoxFit.cover,
                          //   ),
                          // ),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          // color: Colors.red,
                          child: const Align(
                            alignment: Alignment.topRight,
                            child: HeaderNotificationWidget(),
                          ),
                        ),

                        // CircleAvatar(
                        //   radius: 15.r,
                        //   backgroundColor: Colors.white38,
                        //   child: Image.asset(
                        //     "assets/images/png/marketing.png",
                        //     width: 15.w,
                        //   ),
                        // ),
                      ],
                    ),
                    // SizedBox(width: 10.w),
                    // HeaderColumnWidget(
                    //   title: '${"plan_new".tr}:',
                    //   textWidth: 13.sp,
                    //   value: Functions.getTranslate(
                    //       enValue: controller.homeController
                    //               .getUser()!
                    //               .plan
                    //               ?.enName! ??
                    //           '',
                    //       arValue: controller.homeController
                    //               .getUser()!
                    //               .plan
                    //               ?.name! ??
                    //           ''),
                    // ),
                  ],
                ),
              ),
            ),
            // SizedBox(width: 22.w),
          ],
        ),
      ),
    );
  }
}
