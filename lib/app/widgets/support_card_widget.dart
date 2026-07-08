import 'package:accordion/accordion.dart';
import 'package:fundbucks/app/modules/support_card/controllers/support_card_controller.dart';
import 'package:fundbucks/app/modules/support_card/providers/support_card_provider.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SupportCardWidget extends GetView<SupportCardController> {
  const SupportCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SupportCardController>(
      init: SupportCardController(
          supportCardProvider: Get.find<SupportCardProvider>()),
      builder: (controller) => Container(
          child: Accordion(
        maxOpenSections: 4,
        accordionId: "2",
        // scrollIntoViewOfItems: ScrollIntoViewOfItems,
        disableScrolling: true,
        children: controller.supportCardItemList.asMap().entries.map((entry) {
          final index = entry.key;
          final element = entry.value;

          return AccordionSection(
            // isOpen: true,

            isOpen: element.isExpanded,
            // onOpenSection: () {
            //   for (int i = 0;
            //       i < controller.accordionOpenStates.length;
            //       i++) {
            //     controller.accordionOpenStates[i].value =
            //         false;
            //   }
            //   controller.accordionOpenStates[index].value =
            //       true;
            // },
            // onCloseSection: () => controller
            //     .accordionOpenStates[index].value = false,
            // key: Key(index.toString()),
            contentBorderColor: ThemeController.to.getIsDarkMode
                ? greyColor.withOpacity(.39)
                : strokeColor,
            headerBorderColor: ThemeController.to.getIsDarkMode
                ? greyColor.withOpacity(.39)
                : strokeColor,
            contentBorderWidth: 2,
            headerBorderWidth: 2,
            headerBorderColorOpened: ThemeController.to.getIsDarkMode
                ? greyColor.withOpacity(.39)
                : strokeColor,
            leftIcon: Container(
              width: 30.w,
              height: 30.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white10),
                color: mainColor.withOpacity(.1),
              ),
              child: Icon(Icons.question_mark_outlined, color: mainColor),
            ),
            contentBackgroundColor: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
            rightIcon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: ThemeController.to.getIsDarkMode
                  ? bottomBarItemColorDarkTheme
                  : unselectedBottomBarItemColorLightTheme,
            ),
            headerBackgroundColor: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
            headerPadding: EdgeInsets.all(12),
            header: Text(
              Get.locale?.languageCode.compareTo('ar') == 0
                  ? element.title
                  : element.enTitle,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: ThemeController.to.getIsDarkMode
                    ? bottomBarItemColorDarkTheme
                    : unselectedBottomBarItemColorLightTheme,
                fontSize: 15.sp,
              ),
            ),
            content: Text(Get.locale?.languageCode.compareTo('ar') == 0
                ? element.body
                : element.enBody),
          );
        }).toList(),
      )

          //  ExpansionPanelList(
          //   elevation: 4,
          //   expansionCallback: (int index, bool isExpanded) {
          //     log("the update is: ${isExpanded}");
          //     controller.supportCardItemList[index].isExpanded =
          //         !controller.supportCardItemList[index].isExpanded;
          //     controller.update();
          //   },
          //   expandedHeaderPadding: EdgeInsets.symmetric(vertical: 1.h),
          //   children: controller.supportCardItemList
          //       .map<ExpansionPanel>(
          //         (e) => ExpansionPanel(
          //           isExpanded: e.isExpanded,
          //           canTapOnHeader: true,
          //           backgroundColor: ThemeController.to.getIsDarkMode
          //               ? containerColorDarkTheme
          //               : containerColorLightTheme,
          //           headerBuilder: (context, isExpanded) => Padding(
          //             padding: EdgeInsets.symmetric(
          //               horizontal: 10.w,
          //             ),
          //             child: Row(
          //               crossAxisAlignment: CrossAxisAlignment.center,
          //               children: [
          //                 Text(
          //                   Get.locale?.languageCode.compareTo('ar') == 0
          //                       ? e.title
          //                       : e.enTitle,
          //                   overflow: TextOverflow.ellipsis,
          //                   style: TextStyle(
          //                     fontSize: 14.sp,
          //                     fontWeight: FontWeight.w500,
          //                   ),
          //                   maxLines: 2,
          //                 ),
          //               ],
          //             ),
          //           ),
          //           body: Container(
          //             margin: EdgeInsets.only(bottom: 8.h),
          //             padding: EdgeInsets.only(bottom: 8.h),
          //             child: Text(
          //               Get.locale?.languageCode.compareTo('ar') == 0
          //                   ? e.body
          //                   : e.enBody,
          //               style: TextStyle(
          //                 fontSize: 12.sp,
          //                 fontWeight: FontWeight.w400,
          //                 color: ThemeController.to.getIsDarkMode
          //                     ? Colors.grey
          //                     : unselectedBottomBarItemColorLightTheme,
          //               ),
          //               textAlign: TextAlign.center,
          //             ),
          //           ),
          //         ),
          //       )
          //       .toList(),
          // ),
          ),
    );
  }
}
