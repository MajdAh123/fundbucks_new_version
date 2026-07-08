
import 'package:fundbucks/app/modules/edit_profile/views/Widgets/ProfileChangeImage.dart';
import 'package:fundbucks/app/modules/edit_profile/providers/user_provider.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
// import 'package:fundbucks/app/widgets/customeAccordion.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ic.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      body: SafeArea(
        child: EditProfilePage()),
    );
  }
}

class EditProfilePage extends GetView<EditProfileController> {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileController>(
      init: EditProfileController(userProvider: Get.find<UserProvider>()),
      builder: (controller) => WillPopScope(
        onWillPop: () async => await controller.showExitConfirmationDialog(),
        child: ListView(
          // mainAxisSize: MainAxisSize.min,
          shrinkWrap: true,
          controller: controller.homeController.controllerEditeProfile,
          // physics: BouncingScrollPhysics(),
          children: [
            Container(
              height: 120.h,
              decoration: BoxDecoration(
                  color: ThemeController.to.getIsDarkMode
                      ? mainColorDarkTheme
                      : mainColor,
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(30))),
              child: Center(
                child: PageHeaderWidget(
                  
                  title: 'profile'.tr,
                  canBack: true,
                  isMartketing: false,
                  MarketingWidth: 0,
                  hasNotificationIcon: true,
                  icon: const SizedBox(),
                  paddingTop: 0,
                  onTapBack: () async => await controller
                      .showExitConfirmationDialog()
                      .then((value) => value ? Get.back() : null),
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Text(controller.fcm_token.value),
            // ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
              child: Form(
                key: controller.getFormKey(),
                autovalidateMode: AutovalidateMode.disabled,
                child: ListView(
                  shrinkWrap: true,
                  // controller: controller.controller,
                  // physics: BouncingScrollPhysics(),
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    const ProfileChangeImageWidget(),
                    SizedBox(height: 15.h),
                    // Obx(() => Accordion(
                    //       maxOpenSections: 4,
                    //       accordionId: "2",
                    //       // scrollIntoViewOfItems: ScrollIntoViewOfItems,
                    //       disableScrolling: true,
                    //       children: controller.profileItemsAccourdions
                    //           .asMap()
                    //           .entries
                    //           .map((entry) {
                    //         final index = entry.key;
                    //         final element = entry.value;

                    //         return AccordionSection(
                    //           // isOpen: true,

                    //           isOpen:
                    //               controller.accordionOpenStates[index].value,
                    //           onOpenSection: () {
                    //             for (int i = 0;
                    //                 i < controller.accordionOpenStates.length;
                    //                 i++) {
                    //               controller.accordionOpenStates[i].value =
                    //                   false;
                    //             }
                    //             controller.accordionOpenStates[index].value =
                    //                 true;
                    //           },
                    //           onCloseSection: () => controller
                    //               .accordionOpenStates[index].value = false,
                    //           key: Key(index.toString()),
                    //           contentBorderColor:
                    //               ThemeController.to.getIsDarkMode
                    //                   ? greyColor.withOpacity(.39)
                    //                   : strokeColor,
                    //           headerBorderColor:
                    //               ThemeController.to.getIsDarkMode
                    //                   ? greyColor.withOpacity(.39)
                    //                   : strokeColor,
                    //           contentBorderWidth: 2,
                    //           headerBorderWidth: 2,
                    //           headerBorderColorOpened:
                    //               ThemeController.to.getIsDarkMode
                    //                   ? greyColor.withOpacity(.39)
                    //                   : strokeColor,
                    //           leftIcon: Container(
                    //             width: 30.w,
                    //             height: 30.w,
                    //             decoration: BoxDecoration(
                    //               borderRadius: BorderRadius.circular(8),
                    //               border: Border.all(color: Colors.white10),
                    //               color: mainColor.withOpacity(.1),
                    //             ),
                    //             child: Icon(element.iconData, color: mainColor),
                    //           ),
                    //           contentBackgroundColor:
                    //               ThemeController.to.getIsDarkMode
                    //                   ? containerColorDarkTheme
                    //                   : containerColorLightTheme,
                    //           rightIcon: Icon(
                    //             Icons.keyboard_arrow_down_rounded,
                    //             color: ThemeController.to.getIsDarkMode
                    //                 ? bottomBarItemColorDarkTheme
                    //                 : unselectedBottomBarItemColorLightTheme,
                    //           ),
                    //           headerBackgroundColor:
                    //               ThemeController.to.getIsDarkMode
                    //                   ? containerColorDarkTheme
                    //                   : containerColorLightTheme,
                    //           headerPadding: EdgeInsets.all(12),
                    //           header: Text(
                    //             element.title.tr,
                    //             style: TextStyle(
                    //               fontWeight: FontWeight.w600,
                    //               color: ThemeController.to.getIsDarkMode
                    //                   ? bottomBarItemColorDarkTheme
                    //                   : unselectedBottomBarItemColorLightTheme,
                    //               fontSize: 15.sp,
                    //             ),
                    //           ),
                    //           content: element.child,
                    //         );
                    //       }).toList(),
                    //     )),

                    // ),
                    // SizedBox(height: 14.h),
                    // MyAccordion(),
                    // SizedBox(height: 14.h),
                    Obx(() => Column(
                          children:
                              controller.profileItemsAccourdions.map((element) {
                            return MyAccordion(
                                id: element.id,
                                title: element.title,
                                isOpen: element.isopen,
                                child: element.child,
                                iconData: element.iconData);
                          }).toList(),
                        )),
                    SizedBox(height: 40.h),
                    Obx(
                      () => controller.getIsLoading()
                          ? Center(child: LoadingLogoWidget())
                          : Container(
                              margin: EdgeInsets.symmetric(horizontal: 17.w),
                              child: TextButton(
                                onPressed: controller.onUpdateButtonClick,
                                style: TextButton.styleFrom(
                                  minimumSize: const Size.fromHeight(50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  // primary: mainColor,
                                  backgroundColor:
                                      ThemeController.to.getIsDarkMode
                                          ? mainColorDarkTheme
                                          : mainColor,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'save'.tr,
                                      style: TextStyle(
                                        //fontFamily: FontFamily.inter,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    ),
                    SizedBox(height: 7.h),
                    Obx(
                      () => controller.getIsDeleteLoading()
                          ? Center(
                              child: LoadingLogoWidget(
                              width: 60,
                            ))
                          : Container(
                              margin: EdgeInsets.fromLTRB(17.w, 12.h, 16.w, 0),
                              child: GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: controller.showDeleteAccountReasonDialog,
                                child: controller.getIsDeleteLoading()
                                    ? Center(
                                        child: LoadingLogoWidget(
                                        width: 60,
                                      ))
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Iconify(
                                            Ic.round_delete_outline,
                                            size: 20,
                                            color: Colors.red,
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            'delete_account'.tr,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: Colors.red,
                                              //fontFamily: FontFamily.inter,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                      //  Container(
                      //     margin: EdgeInsets.symmetric(horizontal: 17.w),
                      //     child: TextButton(
                      //       onPressed:
                      //           controller.showDeleteAccountReasonDialog,
                      //       style: TextButton.styleFrom(
                      //         minimumSize: const Size.fromHeight(50),
                      //         shape: RoundedRectangleBorder(
                      //           borderRadius: BorderRadius.circular(8),
                      //         ),
                      //         // primary: mainColor,
                      //         backgroundColor: secondaryColor,
                      //       ),
                      //       child: Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           Text(
                      //             'delete_account'.tr,
                      //             style: TextStyle(
                      //               //fontFamily: FontFamily.inter,
                      //               fontSize: 13.sp,
                      //               fontWeight: FontWeight.w600,
                      //               color: Colors.white,
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyAccordion extends GetView<EditProfileController> {
  const MyAccordion({
    super.key,
    required this.title,
    required this.isOpen,
    required this.child,
    required this.iconData,
    required this.id,
  });
  final String title;
  final bool isOpen;
  final Widget child;
  final IconData iconData;
  final int id;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 17.w),
        decoration: BoxDecoration(
           
             color: ThemeController.to.getIsDarkMode
                                    ? containerColorDarkTheme
                                    : containerColorLightTheme,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: !ThemeController.to.getIsDarkMode
                                        ? Colors.black.withOpacity(0.1)
                                        : Colors.grey.withOpacity(0.2),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ]
           ),
        child: Column(
          children: [
            Container(
              child: GestureDetector(
                onTap: () => controller.switchVisiblillty(id),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white10),
                          color: mainColor.withOpacity(.1),
                        ),
                        child: Icon(iconData, color: mainColor),
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Expanded(
                        child: Text(title.tr,
                            // maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: ThemeController.to.getIsDarkMode
                                    ? bottomBarItemColorDarkTheme
                                    : unselectedBottomBarItemColorLightTheme,
                                fontSize: 18,
                                fontWeight: FontWeight.w600)),
                      ),
                      Icon(
                        !isOpen
                            ? Icons.keyboard_arrow_down_rounded
                            : Icons.keyboard_arrow_up_rounded,
                        color: ThemeController.to.getIsDarkMode
                            ? bottomBarItemColorDarkTheme
                            : unselectedBottomBarItemColorLightTheme,
                      )
                    ],
                  ),
                ),
              ),
            ),
            GetBuilder<EditProfileController>(
              builder: (controlleru) => AnimatedCrossFade(
                firstChild: SizedBox.shrink(), // when not visible
                secondChild: Container(
                  padding: EdgeInsets.only(top: 15.h),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        width: 2,
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor.withOpacity(.39)
                            : strokeColor,
                      ),
                    ),
                  ),
                  child: child,
                ),
                crossFadeState: isOpen
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: Duration(milliseconds: 100),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProfileItemsAccourdion {
  int id;
  String title;
  IconData iconData;
  bool isopen;
  Widget child;
  ProfileItemsAccourdion(
      this.id, this.title, this.iconData, this.isopen, this.child);
}
