import 'dart:io';

import 'package:fundbucks/app/modules/edit_profile/controllers/edit_profile_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileChangeImageWidget extends GetView<EditProfileController> {
  const ProfileChangeImageWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Align(
          alignment: Alignment.center,
          child: Obx(
            () => controller.getIsPhotoLoading()
                ? Center(
                    child: LoadingLogoWidget(
                    width: 70,
                  ))
                : Stack(
                    children: [
                      !controller.getFilePath().isEmpty
                          ? CircleAvatar(
                              backgroundImage: FileImage(controller.getFile()),
                              radius: 50.r,
                            )
                          : CircleAvatar(
                              radius: 50.r,
                              backgroundImage: NetworkImage(
                                Functions.getUserAvatar(
                                  controller.homeController.getUser()!.avatar ??
                                      '',
                                ),
                              ),
                            ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: controller.showImageSelection,
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ThemeController.to.getIsDarkMode
                                  ? bottomBarItemColorDarkTheme
                                  : mainColor,
                              border: Border.all(
                                color: Colors.black.withOpacity(0.3),
                              ),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      controller.getFilePath().isEmpty
                          ? SizedBox.shrink()
                          : Positioned(
                              left: 0,
                              top: 0,
                              child: GestureDetector(
                                onTap: () {
                                  controller.setImageFilePath(File(''));
                                  controller.setFilePath('');
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    border: Border.all(
                                      color: ThemeController.to.getIsDarkMode
                                          ? bottomBarItemColorDarkTheme
                                          : mainColor,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.red,
                                    size: 13,
                                  ),
                                ),
                              ),
                            ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: GestureDetector(
                          onTap: controller.onResetAvatarButtonClick,
                          child: Obx(
                            () => Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: controller.homeController
                                    .walletColor()
                                    .value,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                              child: Icon(
                                Icons.refresh_rounded,
                                color: Colors.white,
                                size: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
