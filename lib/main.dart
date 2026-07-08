import 'dart:io';
// import 'package:app/generated/generated.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fundbucks/app/Service/ScreenshotProtectionService.dart';
import 'package:fundbucks/app/data/presistent/presistent_data.dart';
import 'package:fundbucks/app/widgets/screenshot_lock_view.dart';
import 'package:fundbucks/app/modules/fontController.dart';
import 'package:fundbucks/app/modules/lanuage_controller.dart';
import 'package:fundbucks/app/modules/notification_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/firebase_options.dart';
import 'package:fundbucks/generated/locales.g.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:timezone/standalone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'app/routes/app_pages.dart';
import 'generated/appsflyer_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppsFlyerService().initSdk();
  await GetStorage.init();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  Get.put(GlobalNotificationController(), permanent: true);
  Get.put<LanguageController>(LanguageController(), permanent: true);
  Get.put<PresistentData>(PresistentData(), permanent: true);
  Get.put<ThemeController>(ThemeController(), permanent: true);
  Get.put<FontController>(FontController(), permanent: true); // NEW

  final presistentData = Get.find<PresistentData>();
  var isDark = presistentData.getDarkMode() ?? false;

  // Apply the last known screenshot-protection state immediately on cold
  // start, before checkUpdate()'s network response arrives, so sensitive
  // screens are never briefly unprotected. Defaults to enabled when unknown.
  if (presistentData.getScreenshotProtectionEnabled() ?? true) {
    ScreenshotProtectionService.enableScreenshotProtection();
  } else {
    await ScreenshotProtectionService.disableScreenshotProtection();
  }

  // iOS can't block a screenshot from being taken, so instead react to it:
  // cover the app with a lock screen the user must re-authenticate past.
  ScreenshotProtectionService.init();
  ScreenshotProtectionService.onScreenshotTaken = () {
    if (Get.isDialogOpen ?? false) return;
    Get.dialog(
      const ScreenshotLockView(),
      barrierDismissible: false,
      barrierColor: Colors.black,
    );
  };

  if (!Platform.isIOS) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        // systemNavigationBarDividerColor: mainColor,

        statusBarIconBrightness: isDark ? Brightness.dark : Brightness.light,
        statusBarColor: isDark ? mainColorDarkTheme : mainColor,
        systemNavigationBarColor: mainColor,
        systemNavigationBarDividerColor: mainColor));
  } else {
    SystemChrome.setSystemUIOverlayStyle(
      isDark
          ? SystemUiOverlayStyle(
              statusBarColor: mainColorDarkTheme,
              statusBarIconBrightness: Brightness.dark,
              systemNavigationBarColor: mainColorDarkTheme,
              systemNavigationBarDividerColor: mainColorDarkTheme)
          : SystemUiOverlayStyle(
              statusBarColor: mainColor,
              statusBarIconBrightness: Brightness.light,
              systemNavigationBarColor: mainColor,
              systemNavigationBarDividerColor: mainColor),
              
    );
  }

  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation("Asia/Kuwait"));

  runApp(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        final languageController = Get.find<LanguageController>();
        languageController.setLanguage('ar');
        final brightness = MediaQuery.platformBrightnessOf(context);

        final themeController = Get.find<ThemeController>();
        final fontController = Get.find<FontController>(); // NEW

        return Obx(() {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaleFactor: fontController.scaleFactor,
            ),
            child: OverlaySupport.global(
              toastTheme: ToastThemeData(),
              child: GetMaterialApp(
                title: "Fundbucks",
                initialRoute: AppPages.INITIAL,
                getPages: AppPages.routes,
                fallbackLocale: Locale(Get.deviceLocale?.languageCode ?? 'en'),
                translationsKeys: AppTranslation.translations,
                localizationsDelegates: [
                  CountryLocalizations.delegate,
                ],
                
                theme: themeController.lightTheme,
                darkTheme: themeController.darkTheme,
                themeMode: (presistentData.getDarkMode() ??
                        (brightness == Brightness.dark))
                    ? ThemeMode.dark
                    : ThemeMode.light,
                home: GetBuilder<GlobalNotificationController>(
                  init: Get.find<GlobalNotificationController>(),
                  builder: (_) => child ?? SizedBox(),
                ),
                debugShowCheckedModeBanner: false,
              ),
            ),
          );
        });
      },
    ),
  );
}
