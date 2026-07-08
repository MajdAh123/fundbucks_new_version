import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      body: Obx(
        () => Column(
          children: [
            Container(
                height: 200.h,
                decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? mainColorDarkTheme
                        : mainColor,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(30))),
                // padding: EdgeInsets.only(top:),
                child: PageHeaderWidget(
                  title: 'notifications'.tr,
                  canBack: false,
                  leading: SizedBox(
                    width: 110,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.of(context).pop(),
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
                      ],
                    ),
                  ),
                  hasNotificationIcon: false,
                  icon: const SizedBox(),
                  marketingWidget: SizedBox(
                    width: 110,
                    child: controller.notifications.length > 0
                        ? InkWell(
                            onTap: controller.readAllNotifications,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: NotificationIndicatorWidget(
                                    isClickable: false,
                                    hasNotification:
                                        controller.notifications.length > 0,
                                  ),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Text(
                                  'mark_all_as_read'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: ThemeController.to.getIsDarkMode
                                        ? bottomBarItemColorDarkTheme
                                        : Colors.white,
                                    //fontFamily: FontFamily.inter,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox(
                            width: 110,
                          ),
                  ),
                  child:
                      GetBuilder<NotificationController>(builder: (controller) {
                    return TabBar(
                      labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
                      isScrollable: false,
                      indicatorColor: Colors.transparent,
                      dividerColor: Colors.transparent,
                      controller: controller.tabCon.value,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white,
                      onTap: (_) => controller.update(),
                      tabs: ['all', 'profile', 'news']
                          .asMap()
                          .entries
                          .map((entry) {
                        int index = entry.key;
                        String label = entry.value;

                        bool isSelected =
                            controller.tabCon.value.index == index;

                        return Tab(
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 5.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: isSelected
                                  ? Colors.white
                                  : Colors.transparent,
                            ),
                            child: Center(
                              child: Text(
                                label.tr,
                                style: TextStyle(
                                  height: 2,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected ? mainColor : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }),
                )),
            Expanded(
                child: Container(
              margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
              child: GetBuilder<NotificationController>(builder: (controller) {
                return controller.loading.value
                    ? ShimmerListViewWidget()
                    : controller
                            .filterNotification(controller.tabCon.value.index)
                            .isEmpty
                        ? Center(
                            child: Text(
                              'no_new_notifications'.tr,
                              // controller.errorType.value,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : TabBarView(
                            controller: controller.tabCon.value,
                            physics: NeverScrollableScrollPhysics(),
                            children: [
                                ListView(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.only(top: 0),
                                  children: [
                                    SizedBox(height: 10.h),
                                    ...controller.filterNotification('').map(
                                          (e) => MyNotificationWidget(
                                            title: e.title ?? '',
                                            time: e.createdAt != null
                                                ? DateFormat(
                                                        'yyyy-MM-dd kk:mm a')
                                                    .format(e.createdAt!)
                                                : '',
                                            description: e.description ?? '',
                                            isRead: e.read == 1,
                                            onTap: () => e.read == 1
                                                ? null
                                                : controller.readNotification(
                                                    e.id, e.title, e.action),
                                            onDeleteTap: () => controller
                                                .deleteNotification(e.id),
                                            wallet: '',
                                          ),
                                        ),
                                  ],
                                ),
                                ListView(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.only(top: 0),
                                  children: [
                                    SizedBox(height: 10.h),
                                    ...controller.filterNotification('').map(
                                          (e) => MyNotificationWidget(
                                            title: e.title ?? 'عام',
                                            time: e.createdAt != null
                                                ? DateFormat(
                                                        'yyyy-MM-dd kk:mm a')
                                                    .format(e.createdAt!)
                                                : '',
                                            description: e.description ?? '',
                                            isRead: e.read == 1,
                                            onTap: () => e.read == 1
                                                ? null
                                                : controller.readNotification(
                                                    e.id, e.title, e.action),
                                            onDeleteTap: () => controller
                                                .deleteNotification(e.id),
                                            wallet: '',
                                          ),
                                        ),
                                  ],
                                ),
                                ListView(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.only(top: 0),
                                  children: [
                                    SizedBox(height: 10.h),
                                    ...controller.filterNotification('سوق').map(
                                          (e) => MyNotificationWidget(
                                            title: e.title ?? '',
                                            time: e.createdAt != null
                                                ? DateFormat(
                                                        'yyyy-MM-dd kk:mm a')
                                                    .format(e.createdAt!)
                                                : '',
                                            description: e.description ?? '',
                                            isRead: e.read == 1,
                                            onTap: () => e.read == 1
                                                ? null
                                                : controller.readNotification(
                                                    e.id, e.title, e.action),
                                            onDeleteTap: () => controller
                                                .deleteNotification(e.id),
                                            wallet: '',
                                          ),
                                        ),
                                  ],
                                ),
                              ]);
              }),
            )),
          ],
        ),
      ),
    );
  }
}

class MyNotificationWidget extends StatelessWidget {
  final String title;
  final String time;
  final String description;
  final bool isRead;
  final VoidCallback onTap;
  final VoidCallback onDeleteTap;
  final String wallet;

  const MyNotificationWidget({
    required this.title,
    required this.time,
    required this.description,
    this.isRead = false,
    required this.onTap,
    required this.onDeleteTap,
    required this.wallet,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
    return Container(
      // color: Colors.red,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                // height: 200,
                margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(colors: [
                      Color(0xffA0C1DF),
                      Color(0xffA0C1DF).withOpacity(.5),
                      ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme.withOpacity(0.3)
                          : Colors.white.withOpacity(0.3),
                    ], begin: Alignment.bottomRight, end: Alignment.topLeft)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color(0xff3073f2)),
                          child: Icon(
                            Icons.stacked_line_chart_rounded,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Column(
                          children: [
                            SizedBox(
                              width: Get.width * .6,
                              child: Text(title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: ThemeController.to.getIsDarkMode
                                        ? containerColorLightTheme
                                        : chartTitleColor,
                                    //fontFamily: FontFamily.inter,
                                    fontSize: 13.sp,
                                  )),
                            ),
                            if (wallet.isNotEmpty) SizedBox(height: 4.h),
                            if (wallet.isNotEmpty)
                              Text("",
                                  style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? unselectedBottomBarItemColorDarkTheme
                                        : Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11.sp,
                                    //fontFamily: FontFamily.inter,
                                  )),
                            SizedBox(height: 8.h),
                            SizedBox(
                              width: Get.width * .6,
                              child: Text(time,
                                  style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? unselectedBottomBarItemColorDarkTheme
                                        : Colors.grey[700],
                                    fontWeight: FontWeight.w600,
                                    fontSize: 11.sp,
                                    //fontFamily: FontFamily.inter,
                                  )),
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      width: Get.width * .6,
                      child: Text(
                        description,
                        style: TextStyle(
                            color: ThemeController.to.getIsDarkMode
                                ? unselectedBottomBarItemColorDarkTheme
                                : unselectedBottomBarItemColorLightTheme,
                            //fontFamily: FontFamily.inter,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.start,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "markAsRead".tr,
                          style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 11.sp),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: onTap,
                          icon: Iconify(
                            Mdi.eye,
                            color: !isRead
                                ? (ThemeController.to.getIsDarkMode
                                    ? bottomBarItemColorDarkTheme
                                    : mainColor)
                                : (ThemeController.to.getIsDarkMode
                                    ? unselectedBottomBarItemColorDarkTheme
                                    : Colors.grey[800]),
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Text(
                          "delete".tr,
                          style: TextStyle(
                              color: Colors.red, fontWeight: FontWeight.w500),
                        ),
                        IconButton(
                          onPressed: onDeleteTap,
                          icon: Iconify(
                            Mdi.delete,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              if (!isRead)
                Positioned(
                  left:isAr? 50:null,
                  right:isAr? null: 50,
                  top: 40,
                  child: CircleAvatar(
                    radius: 7,
                    backgroundColor: mainColor,
                  ),
                )
            ],
          )
        ],
      ),
    );
  }
}
