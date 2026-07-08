import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PageHeaderWidget extends GetView<HomeController> {
  final String title;
  final bool canBack;
  final bool hasNotificationIcon;
  final Widget? icon;
  final Widget? leading;
  final double paddingTop;
  final void Function()? onTapBack;
  final Widget? child;
  final bool isMartketing;
  final double MarketingWidth;
  final Widget? marketingWidget;

  const PageHeaderWidget(
      {Key? key,
      required this.title,
      this.canBack = false,
      this.hasNotificationIcon = false,
      this.icon,
      this.leading,
      this.paddingTop = 35,
      this.onTapBack,
      this.child,
      this.isMartketing = true,
      this.MarketingWidth = 30,
      this.marketingWidget})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: paddingTop.h),
      margin:
          EdgeInsets.only(top: canBack ? 10.h : 15.h, left: 15.w, right: 17.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              canBack
                  ? InkWell(
                      onTap: onTapBack == null
                          ? () => Navigator.of(context).pop()
                          : onTapBack,
                      child: Container(
                        width: 32.67.w,
                        height: 32.67.h,
                        padding: EdgeInsets.symmetric(vertical: 3.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            width: 4,
                            color: Colors.white.withOpacity(0.2),
                          ),
                          color: Colors.transparent,
                        ),
                        child: SizedBox(
                          width: 13.79.w,
                          height: 14.83.h,
                          child: Iconify(
                            Get.locale?.languageCode.compareTo('ar') == 0
                                ? MaterialSymbols.arrow_forward_rounded
                                : MaterialSymbols.arrow_back_rounded,
                            color: Colors.white,
                            size: 15,
                          ),
                        ),
                        // color: Colors.white,
                      ),
                    )
                  : leading != null
                      ? leading!
                      : SizedBox(width: 55.w),
              // canBack ? const SizedBox.shrink() : SizedBox(width: 25.67.w),
              // Row(
              //   children: [
              //     Text(
              //       title,
              //       style: TextStyle(
              //         fontSize: 18.sp,
              //         //fontFamily: FontFamily.inter,
              //         fontWeight: FontWeight.w400,
              //         color: Colors.white,
              //       ),
              //       textAlign: TextAlign.center,
              //     ),
              //     SizedBox(
              //       width: leading != null ? 30 : 0,
              //     ),
              //   ],
              // ),
              controller.getUser()!.avatar == null
                  ? SizedBox()
                  : Column(
                      children: [
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.r),
                              boxShadow: [
                                BoxShadow(
                                  color: controller.walletColor().value,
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
                                  controller.getUser()!.avatar ?? '',
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 18.sp,
                            //fontFamily: FontFamily.inter,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  !isMartketing
                      ? SizedBox(
                          width: MarketingWidth.w,
                        )
                      : marketingWidget ??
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
                  hasNotificationIcon || icon == null
                      ? NotificationIndicatorWidget(
                          hasNotification: controller.getIsThereNotification(),
                        )
                      : icon!,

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
            ],
          ),
          child ?? const SizedBox.shrink(),
        ],
      ),
    );
  }
}
