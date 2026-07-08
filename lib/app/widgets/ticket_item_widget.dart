import 'package:fundbucks/app/modules/home/controllers/contact_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TicketItemWidget extends GetView<ContactController> {
  final bool hasNotification;
  final bool isClosed;
  final int id;
  final int status;
  final String ticketId;
  final String title;
  final String desc;
  final String avatar;
  final String message;
  final bool isAdmin;
  final String date;
  final String created_at;
  const TicketItemWidget({
    Key? key,
    this.hasNotification = false,
    this.isClosed = false,
    required this.id,
    required this.status,
    required this.ticketId,
    required this.title,
    required this.desc,
    required this.avatar,
    required this.message,
    required this.isAdmin,
    required this.date,
    required this.created_at,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        status == 0
            ? null
            : Get.toNamed('/ticket', arguments: [
                id, // 0
                'ticket'.trParams({'id': ticketId}), // 1
                title, // 2
                desc, // 3
                created_at, // 4
                isClosed, // 5
                status, // 6
              ]);
      },
      child: Container(
        width: 343.w,
        // height: 120.h,
        // constraints: BoxConstraints(maxHeight: 130.h),
        margin: EdgeInsets.only(bottom: 15.h, top: 0),
        padding:
            EdgeInsets.only(left: 15.w, right: 15.w, top: 10.h, bottom: 11.h),
        decoration: BoxDecoration(
          color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                                    color: !ThemeController.to.getIsDarkMode
                                        ? Colors.black.withOpacity(0.3)
                                        : Colors.grey.withOpacity(0.6),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                      ]
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 25.r,
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(avatar),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  flex: 4,
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              // !isClosed
                              //     ? 'opened_ticket'
                              //         .trParams({'id': ticketId, 'name': title})
                              //     : 'closed_ticket'
                              //         .trParams({'id': ticketId, 'name': title}),
                              style: TextStyle(
                                //fontFamily: FontFamily.inter,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: ThemeController.to.getIsDarkMode
                                    ? containerColorLightTheme
                                    : chartTitleColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: 15,
                            color: Colors.grey[400],
                          )
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        isClosed
                            ? title
                            : Functions.getLatestMessage(isAdmin, message),
                        style: TextStyle(
                          //fontFamily: FontFamily.inter,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? containerColorLightTheme
                              : chartTitleColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: true,
                      ),
                      SizedBox(height: 5.h),
                      // status == 0
                      //     ? Text(
                      //         'wait_for_response'.tr,
                      //         style: TextStyle(
                      //           //fontFamily: FontFamily.inter,
                      //           fontSize: 12.sp,
                      //           fontWeight: FontWeight.bold,
                      //           color: ThemeController.to.getIsDarkMode
                      //               ? unselectedBottomBarItemColorDarkTheme
                      //               : chartTitleColor,
                      //         ),
                      //         overflow: TextOverflow.ellipsis,
                      //         maxLines: 1,
                      //         softWrap: true,
                      //       )
                      //     : SizedBox.shrink(),
                      // isClosed
                      //     ? Row(
                      //         mainAxisAlignment: MainAxisAlignment.end,
                      //         crossAxisAlignment: CrossAxisAlignment.end,
                      //         children: [
                      //           Text(
                      //             created_at,
                      //             style: TextStyle(
                      //                 fontSize: 11.sp,
                      //                 fontWeight: FontWeight.w500,
                      //                 color: Colors.grey),
                      //             // textAlign: TextAlign.end,
                      //           ),
                      //         ],
                      //       )
                      //     : SizedBox.shrink(),
                    ],
                  ),
                ),

                status != 1
                    ? SizedBox.shrink()
                    : Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          hasNotification
                              ? Expanded(
                                  flex: 0,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.orange.shade400,
                                        radius: 3.h,
                                      ),
                                      // Spacer(),
                                      // SizedBox(height: 5.h),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                          // Expanded(
                          //   flex: 1,
                          //   child: Column(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Icon(Icons.arrow_back_ios_new_outlined)
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                // Spacer(),
              ],
            ),
            SizedBox(
              height: 15.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                isClosed
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            created_at,
                            style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey),
                            // textAlign: TextAlign.end,
                          ),
                        ],
                      )
                    : Text(
                        date,
                        style: TextStyle(
                          //fontFamily: FontFamily.inter,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? containerColorLightTheme
                              : chartTitleColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: true,
                      ),
                isClosed
                    ? SizedBox()
                    : status == 0
                        ? Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffFEF9C3)),
                            child: Text(
                              "wait_for_response".tr,
                              style: TextStyle(
                                  color: Color(0xffC0A267),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        : Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffE9EEFC)),
                            child: Text(
                              "in_process".tr,
                              style: TextStyle(
                                  color: Color(0xff8199D8),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
              ],
            )
          ],
        ),
      ),
    );
  }
}
