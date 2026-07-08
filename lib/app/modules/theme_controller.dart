import 'package:fundbucks/app/modules/lanuage_controller.dart';
import 'package:fundbucks/generated/generated.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// The app has a single, permanently-dark visual theme (no light mode).
class ThemeController extends GetxController {
  static ThemeController get to => Get.find();

  bool get getIsDarkMode => true;

  final languageController = Get.find<LanguageController>();

  getFontFamilyBasedOnLang() {
    return languageController.getLanguage().compareTo('ar') == 0
        ? FontFamily.tajawal
        : FontFamily.inter;
  }

  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: Color(0xFF004366),
      fontFamily: Get.locale?.languageCode.compareTo('ar') == 0
          ? FontFamily.tajawal
          : FontFamily.inter,
      colorScheme: ColorScheme.fromSwatch(
          backgroundColor: Color(0xFF17191F), brightness: Brightness.dark),
    );
  }

  @override
  void onInit() {
    Get.changeThemeMode(ThemeMode.dark);
    super.onInit();
  }
}
