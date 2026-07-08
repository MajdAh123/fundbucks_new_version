import 'package:fundbucks/app/modules/home/controllers/profile_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';

class ProfilePageView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        children: [
          Container(
            height: 150.h,
            decoration: BoxDecoration(
                color: ThemeController.to.getIsDarkMode
                    ? mainColorDarkTheme
                    : mainColor,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(30.r))),
          ),
          PageHeaderWidget(
            title: 'profile'.tr,
            leading: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10),
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(.3)
                      // border: Border.all(color: Colors.white, width: 1
                      // top: BorderSide(
                      //     color: ThemeController.to.getIsDarkMode
                      //         ? mainColorDarkTheme
                      //         : mainColor,
                      //     width: 2),
                      // bottom: BorderSide(

                      // color:
                      // ThemeController.to.getIsDarkMode
                      //     ? bottomBarItemColorDarkTheme
                      //     : mainColor,
                      // width: 2)
                      // ),
                      ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 3.h),
                        child: Text(
                          "${controller.homeController.getUser()?.account_number.toString()}",
                          style: TextStyle(
                            fontSize: 11.sp,
                            letterSpacing: 2,
                            // fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 30.w,
                ),
              ],
            ),
            marketingWidget: SizedBox(
              width: 85.w,
            ),
            // marketingWidget: Obx(
            //   () => GestureDetector(
            //     onTap: controller.signOut,
            //     child: controller.getIsLoading()
            //         ? SizedBox(
            //             width: 85.w,
            //           )
            //         : Container(
            //             margin: EdgeInsets.only(top: 10),
            //             padding:
            //                 EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            //             decoration: BoxDecoration(
            //                 borderRadius: BorderRadius.circular(20),
            //                 color: Colors.white.withOpacity(.3)),
            //             child: Row(
            //               mainAxisAlignment: MainAxisAlignment.center,
            //               crossAxisAlignment: CrossAxisAlignment.center,
            //               mainAxisSize: MainAxisSize.min,
            //               children: [
            //                 Container(
            //                   margin: EdgeInsets.only(top: 3.h),
            //                   child: Text(
            //                     "sign_out".tr,
            //                     style: TextStyle(
            //                       fontSize: 9.sp,
            //                       // letterSpacing: 2,
            //                       // fontWeight: FontWeight.bold,
            //                       color: Colors.white,
            //                     ),
            //                     textAlign: TextAlign.center,
            //                   ),
            //                 ),
            //                 SizedBox(
            //                   width: 4.w,
            //                 ),
            //                 Icon(
            //                   Icons.power_settings_new,
            //                   size: 15,
            //                   color: ThemeController.to.getIsDarkMode
            //                       ? bottomBarItemColorDarkTheme
            //                       : Colors.white,
            //                 ),
            //               ],
            //             ),
            //           ),
            //   ),
            // ),
          ),
          Container(
            margin: EdgeInsets.only(top: 140.h),
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                const ProfileAccountInformationWidget(),
                // if (!controller.checkIfBankingDetailsExists())
                // if (controller.getIfUserCanHaveTestMode()) ...[
                SizedBox(
                  height: 10.h,
                ),
                controller.homeController.getUser()!.type?.compareTo('test') ==
                        0
                    ? SwitchListTile.adaptive(
                        // shape: ShapeBorder,
                        inactiveTrackColor: ThemeController.to.getIsDarkMode
                            ? greyColor
                            : greyReportBackground,
                        value: controller.getIsTestAccount(),
                        onChanged: (value) {
                          controller.showTestModeDialog();
                        },

                        title: Text(
                          'test_mode_label'.tr,
                          style: TextStyle(
                            //fontFamily: FontFamily.inter,
                            color: ThemeController.to.getIsDarkMode
                                ? unselectedBottomBarItemColorDarkTheme
                                : unselectedBottomBarItemColorLightTheme,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        activeColor: secondaryColor,
                      )
                    : controller.homeController.getUser()!.isBankVer == 0
                        ? Container(
                            margin: EdgeInsets.only(bottom: 10.h),
                            color: ThemeController.to.getIsDarkMode
                                ? mainColorDarkTheme.withOpacity(.4)
                                : Color.fromARGB(255, 220, 233, 253),
                            child: SwitchListTile.adaptive(
                              // shape: ShapeBorder,
                              splashRadius: 20,

                              // materialTapTargetSize:
                              //     MaterialTapTargetSize.,
                              inactiveTrackColor:
                                  ThemeController.to.getIsDarkMode
                                      ? greyColor
                                      : greyReportBackground,
                              value: controller.getIsTestAccount(),
                              onChanged: (value) {
                                controller.showTestModeDialog();
                              },
                              secondary: Iconify(
                                MaterialSymbols.info_outline_rounded,
                                color: ThemeController.to.getIsDarkMode
                                    ? mainColorDarkTheme
                                    : mainColor,
                                size: 20,
                              ),

                              //  Container(
                              //   width: 20,
                              //   height: 30,
                              //   color: Colors.red,
                              // ),
                              title: Text(
                                'test_mode_label'.tr,
                                style: TextStyle(
                                  //fontFamily: FontFamily.inter,
                                  color: ThemeController.to.getIsDarkMode
                                      ? unselectedBottomBarItemColorDarkTheme
                                      : unselectedBottomBarItemColorLightTheme,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                'Try-the-app-risk-free'.tr,
                                style: TextStyle(
                                  //fontFamily: FontFamily.inter,
                                  color: ThemeController.to.getIsDarkMode
                                      ? unselectedBottomBarItemColorDarkTheme
                                      : softGreyColor,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              activeColor: secondaryColor,
                            ),
                          )
                        : SizedBox(height: 15.h),

                // ],
                // SizedBox(height: 15.h),

                OptionItemWidget(
                    title: 'account_information'.tr,
                    haveIcon: true,
                    icon: Iconify(
                      MaterialSymbols.person_2_outline_rounded,
                      color:mainColor,
                      size: 20,
                    ),
                    iswarning:
                        controller.homeController.passport_status.value == 0,
                    onTap: () {
                      Get.toNamed(
                        '/edit-profile',
                      );
                    }),
                // Divider(height: 0, color: Colors.grey[400]),
                OptionItemWidget(
                  title: 'notifications'.tr,
                  haveIcon: true,
                  icon: Iconify(
                    MaterialSymbols.notifications_outline_rounded,
                    color: mainColor,
                    size: 20,
                  ),
                  onTap: () {
                    Get.toNamed('/notification');
                  },
                ),
                OptionItemWidget(
                    title: 'settings'.tr,
                    haveIcon: true,
                    icon: Iconify(
                      MaterialSymbols.settings_outline_rounded,
                      color:  mainColor,
                      size: 20,
                    ),
                    onTap: () {
                      Get.toNamed('/setting');
                      // Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (_) => const SettingScreen()));
                    }),
                // OptionItemWidget(
                //     title: 'affiliate_marketing'.tr,
                //     haveIcon: true,
                //     icon: Iconify(
                //       MaterialSymbols.group_outline_rounded,
                //       color: ThemeController.to.getIsDarkMode
                //           ? unselectedBottomBarItemColorDarkTheme
                //               .withOpacity(.6)
                //           : softGreyColor.withOpacity(.6),
                //       size: 20,
                //     ),
                //     onTap: () {
                //       Get.toNamed('/marketing');
                //       // Navigator.of(context).push(MaterialPageRoute(
                //       //     builder: (_) => const SettingScreen()));
                //     }),
                // Divider(height: 0, color: Colors.grey[400]),
                OptionItemWidget(
                    haveIcon: true,
                    icon: Iconify(
                      MaterialSymbols.question_mark,
                      color: mainColor,
                      size: 20,
                    ),
                    title: 'faq'.tr,
                    onTap: () => Get.toNamed('/support-card')),
                // Divider(height: 0, color: Colors.grey[400]),
                OptionItemWidget(
                  haveIcon: true,
                  icon: Iconify(
                    MaterialSymbols.info_outline_rounded,
                    color: mainColor,
                    size: 20,
                  ),
                  title: 'about'.tr,
                  onTap: () => Get.toNamed(
                    '/about-us',
                  ),
                ),
                // Divider(height: 0, color: Colors.grey[400]),
                OptionItemWidget(
                  title: 'terms_and_conditions'.tr,
                  haveIcon: true,
                  icon: Iconify(
                    MaterialSymbols.lock_outline,
                    color: mainColor,
                  ),
                  onTap: () => Get.toNamed(
                    '/webview',
                    arguments: ['terms_and_conditions'.tr, 1],
                  ),
                ),
                // Divider(height: 0, color: Colors.grey[400]),
                OptionItemWidget(
                  title: 'privacy_policy'.tr,
                  haveIcon: true,
                  icon: Iconify(
                    MaterialSymbols.lock_clock_outline_rounded,
                    color: mainColor,
                    size: 20,
                  ),
                  onTap: () => Get.toNamed(
                    '/webview',
                    arguments: ['privacy_policy'.tr, 0],
                  ),
                  isLastItem: true,
                ),
                // Divider(height: 0, color: Colors.grey[400]),
                LogoutItemWidget(),
                SizedBox(height: 15.h),
                // DeleteAccountItemWidget(),
                // SizedBox(height: 30.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LogoutItemWidget extends GetView<ProfileController> {
  const LogoutItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        margin: EdgeInsets.fromLTRB(17.w, 18.h, 16.w, 0),
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: controller.signOut,
          child: controller.getIsLoading()
              ? Center(
                  child: LoadingLogoWidget(),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.power_settings_new,
                      size: 20,
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.orange[700]
                          : Colors.orange[700],
                    ),
                    SizedBox(width: 8.w),
                    Text('sign_out'.tr,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: ThemeController.to.getIsDarkMode
                              ? Colors.orange[700]
                              : Colors.orange[700],
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w500,
                        )),
                  ],
                ),
        ),
      ),
    );
  }
}

// class DeleteAccountItemWidget extends GetView<EditProfileController> {
//   const DeleteAccountItemWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => Container(
//         margin: EdgeInsets.fromLTRB(17.w, 18.h, 16.w, 0),
//         child: GestureDetector(
//           behavior: HitTestBehavior.translucent,
//           onTap: controller.showDeleteAccountReasonDialog,
//           child: controller.getIsDeleteLoading()
//               ? Center(
//                   child: SizedBox(
//                     width: 20.w,
//                     height: 20.h,
//                     child: CircularProgressIndicator(),
//                   ),
//                 )
//               : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Iconify(
//                       Ic.round_delete_outline,
//                       size: 20,
//                       color: Colors.red.shade400,
//                     ),
//                     SizedBox(width: 8.w),
//                     Text(
//                       'delete_account'.tr,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.red.shade400,
//                         //fontFamily: FontFamily.inter,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }
