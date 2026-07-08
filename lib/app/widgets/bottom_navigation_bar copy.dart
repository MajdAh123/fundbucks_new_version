import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:fundbucks/app/modules/home/controllers/contact_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class StretchedBottomNavigationBar extends GetView<HomeController> {
  StretchedBottomNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (con_) {
       final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
    print("Current delayIndex is : ${controller.delayIndex.value}");
    print("Current Index is : ${controller.index.value}");
      return Obx(
        () => SizedBox(
          // height: 85.h,
          // color: Colors.red,
          child: AnimatedNotchBottomBar(
            durationInMilliSeconds: 3,
            circleMargin: 10,
            elevation: 10,
            notchColor:ThemeController.to.getIsDarkMode?Color.fromARGB(255, 4, 119, 67): Color(0xff23B371),
      // topMargin: 20,
            // pageController: controller.pageController,
            showLabel: true,
            bottomBarWidth: MediaQuery.of(context).size.width,
            removeMargins: true,
            bottomBarHeight: 65.h,
            showTopRadius: true,
            shadowElevation: 5,

            itemLabelStyle: TextStyle(
              fontSize: 12.sp,
              color: ThemeController.to.getIsDarkMode
                  ? Colors.white
                  : Colors.white,
            ),
            // notchColor: Colors.red,

            color: ThemeController.to.getIsDarkMode
                ? mainColorDarkTheme
                : mainColor,
               
            // pageController: _pageController,
            bottomBarItems:isAr? [
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Person.png',
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      :ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      : ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                  'assets/images/png/bottombar/Person.png',
                ),
                // itemLabel: 'profile'.tr,
                itemLabelWidget: Text(
                  'profile'.tr,
                  style: TextStyle(
                    color: controller.passport_status.value == 0
                        ? Colors.amber
                        : ThemeController.to.getIsDarkMode
                            ? Colors.grey[500]
                            : Colors.white,
                    fontSize:Get.width>450?14: 12,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Stack(
                  children: [
                    Image.asset(
                      'assets/images/png/bottombar/marketing.png',
                      color: Get.find<ContactController>()
                              .checkIfTheresANewMessage()
                          ? Colors.amber
                          : ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                    ),
                  ],
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/marketing.png',
                  color:
                      ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                itemLabelWidget: Text(
                  'marketing'.tr,
                  style: TextStyle(
                    color:
                        ThemeController.to.getIsDarkMode
                                ? Colors.grey[500]
                                : Colors.white,
                    fontSize: Get.width>450?13: 11,
                  ),
                  textAlign: TextAlign.center,
                ),
                // itemLabel: 'contact_us'.tr,
              ),

              ///svg item
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color:ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                itemLabelWidget: Text(
                  'account'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize: Get.width>450?13: 11,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                // itemLabel: 'transfer'.tr,
                itemLabelWidget: Text(
                  'requests'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize: Get.width>450?14: 12,
                  ),
                  maxLines: 2,
                ),
              ),

              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Purchase Order.png',
                 
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  
                  'assets/images/png/bottombar/Purchase Order.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                // itemLabel: 'reports'.tr,
                itemLabelWidget: Text(
                  'the_reports'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize: Get.width>450?14: 12,
                  
                    
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ]
            :
              [BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Person.png',
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      :ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      : ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                  'assets/images/png/bottombar/Person.png',
                ),
                // itemLabel: 'profile'.tr,
                itemLabelWidget: Text(
                  'profile'.tr,
                  style: TextStyle(
                    color: controller.passport_status.value == 0
                        ? Colors.amber
                        : ThemeController.to.getIsDarkMode
                            ? Colors.grey[500]
                            : Colors.white,
                    fontSize: Get.width>450?14: 12,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Stack(
                  children: [
                    Image.asset(
                      'assets/images/png/bottombar/marketing.png',
                      color: Get.find<ContactController>()
                              .checkIfTheresANewMessage()
                          ? Colors.amber
                          : ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                    ),
                  ],
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/marketing.png',
                  color:
                      ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                itemLabelWidget: Text(
                  'marketing'.tr,
                  style: TextStyle(
                    color:
                        ThemeController.to.getIsDarkMode
                                ? Colors.grey[500]
                                : Colors.white,
                    fontSize:Get.width>450?12: 10.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                // itemLabel: 'contact_us'.tr,
              ),

              ///svg item
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color:ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                itemLabelWidget: Text(
                  'account'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize: Get.width>450?13: 11,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                // itemLabel: 'transfer'.tr,
                itemLabelWidget: Text(
                  'requests'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize:Get.width>450?13: 12,
                  ),
                  maxLines: 2,
                ),
              ),

              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Purchase Order.png',
                 
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                activeItem: Image.asset(
                  
                  'assets/images/png/bottombar/Purchase Order.png',
                  color: ThemeController.to.getIsDarkMode?Colors.grey[500]: Colors.white,
                ),
                // itemLabel: 'reports'.tr,
                itemLabelWidget: Text(
                  'reports'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.grey[500]
                        : Colors.white,
                    fontSize: Get.width>450?14: 12,
                  
                    
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ].reversed.toList(),
            
            notchBottomBarController: NotchBottomBarController(
              index: controller.delayIndex.value,
            ),
            onTap: (int value) {
              controller.setIndex(value);
              con_.update();
              // controller.navigatePage(value);
            },
            kIconSize: 24,
            kBottomRadius: 0,
          ),
        ),
      );
    });

  }
}