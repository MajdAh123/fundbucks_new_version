import 'dart:async';
import 'dart:io' show Platform;

import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/modules/splash/providers/splash_provider.dart';
import 'package:fundbucks/app/utils/constant.dart';
import 'package:open_store/open_store.dart';
import 'package:typewritertext/typewritertext.dart';

/// Result statuses for local authentication
enum LocalAuthStatus {
  success,
  userCanceled,
  notAvailable, // device not supported
  notEnrolled, // no biometrics/passcode enrolled
  lockedOut, // temporary lockout
  permanentlyLockedOut,
  error,
}

class SplashController extends GetxController
    with SingleGetTickerProviderMixin, WidgetsBindingObserver {
  // DI
  final SplashProvider splashProvider;
  SplashController({required this.splashProvider});

  // Persistent store
  final presistentData = PresistentData();

  // Animations
  late AnimationController animationController;
  late Animation<double> animation;

  // Update state
  final isThereNewUpdate = false.obs;
  final creatAccountChoice = true.obs;
  final newAppVersion = ''.obs;
  final newAppDesc = ''.obs;
  final mustUpdate = false.obs;
  final appleAppId = ''.obs;
  final activeLocalAuth = true.obs;
  final isLoading = false.obs;

  // Local auth
  static final _auth = LocalAuthentication();
  bool _authInProgress = false; // guard against multiple prompts

  // Navigation guards
  bool _navDone = false;
  Timer? _navTimer;

  // Typewriter
  final writeController = TypeWriterController(
    autorun: false,
    text: ' FundBucks',
    duration: const Duration(milliseconds: 100),
  );
  final RxString startTyping = ''.obs;

  // ------------------------ Lifecycle ------------------------ //
  @override
  Future<void> onInit() async {
    WidgetsBinding.instance.addObserver(this);

    animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    animation = CurvedAnimation(parent: animationController, curve: Curves.easeInOut);
    animationController.forward();

    initLocalAuth();

    // Precache assets safely (context is not always ready here; guard it)
    Future.microtask(() {
      final ctx = Get.context;
      if (ctx != null) {
        precacheImage(const AssetImage('assets/images/png/snackbarLogo.png'), ctx);
      }
    });

    // Locale
    String? langCode = await presistentData.readLocaleCode();
    Get.updateLocale(Locale(langCode ?? 'en'));

    // Check update
    checkUpdate();

    super.onInit();
  }

  @override
  void onReady() {
    _startType();

    // When loading finishes, schedule a single navigation
    ever<bool>(isLoading, (loading) {
      if (!loading) _scheduleNavigateOnce();
    });
    if (!isLoading.value) _scheduleNavigateOnce();

    super.onReady();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _navTimer?.cancel();
    animationController.dispose();
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Prevent re-prompts on iOS when returning from background.
    if (state == AppLifecycleState.paused) {
      _auth.stopAuthentication(); // no-op on iOS but safe
      _authInProgress = false;
    }
  }

  // ------------------------ Typing ------------------------ //
  Future<void> _startType() async {
    await Future.delayed(const Duration(seconds: 1));
    await writeController.start();
  }

  // ------------------------ Update Check ------------------------ //
  void checkUpdate() {
    isLoading.value = true;
    splashProvider.checkUpdate().then((resp) {
      isLoading.value = false;
      print("55555555555555555555555555555555");
      if (resp.statusCode == 200) {
        final body = resp.body;
        print("version: $body");
        final isAndroid = (defaultTargetPlatform == TargetPlatform.android);

        final version = isAndroid ? body['data']['version'] : body['data']['apple_version'];
        if (version == null) return;

        newAppVersion.value = version as String;
        newAppDesc.value = ((isAndroid ? body['data']['desc'] : body['data']['apple_desc']) ?? '') as String;
        mustUpdate.value = (isAndroid ? body['data']['must_update'] : body['data']['apple_must_update']) as bool;
        appleAppId.value = (body['data']['apple_app_id'] ?? '') as String;
        creatAccountChoice.value = body['data']['accept_new_users'] as bool;

        // isThereNewUpdate.value = !_isNewVersion(version);
          bool showUpdateDialog= _isNewVersion(version);
        print("uhsduhuuhu:${_isNewVersion(version)}");


        if(showUpdateDialog){
          // isThereNewUpdate.value = true;
          _showUpdateDialog();
      }
    }});
  }

  bool _isNewVersion(String version) {
    print(version);
    print(appVersion);
    // Compare current appVersion (from constants) with remote version
    return appVersion.compareTo(version) != 0;
    // print(appVersion==version);
    //  return appVersion==version;
  }

  void _showUpdateDialog() {
    Get.dialog(
      barrierDismissible: !mustUpdate.value,
      WillPopScope(
        onWillPop: () async => !mustUpdate.value,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.h, vertical: 10.h),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: ThemeController.to.getIsDarkMode
                          ? greyColor.withOpacity(.39)
                          : greyColor,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Text(
                          'new_update'.tr,
                          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          newAppDesc.value,
                          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 30.h),
                        Row(children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                OpenStore.instance.open(
                                  appStoreId: appleAppId.value,
                                  androidAppBundleId: 'com.fundbucks.app',
                                );
                              },
                              style: TextButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                backgroundColor: ThemeController.to.getIsDarkMode
                                    ? mainColorDarkTheme
                                    : mainColor,
                              ),
                              child: Center(
                                child: Text(
                                  'update_version'.tr,
                                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          if (!mustUpdate.value)
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  if (Get.isDialogOpen ?? false) Get.back(closeOverlays: true);
                                },
                                style: TextButton.styleFrom(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  backgroundColor: Colors.grey[300],
                                ),
                                child: Center(
                                  child: Text(
                                    'maybe_later'.tr,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: ThemeController.to.getIsDarkMode ? mainColorDarkTheme : mainColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ]),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------ First time flag ------------------------ //
  bool isFirstTime() {
    final v = presistentData.getIsFirstTime();
    if (v == null) {
      presistentData.writeIsFirstTime(true);
      return true;
    }
    return v;
  }

  void initLocalAuth() {
    final v = presistentData.getLocalAuth();
    if (v == null) {
      presistentData.writeLocalAuth(false);
      activeLocalAuth.value = false;
    } else {
      activeLocalAuth.value = v;
    }
  }

  // ------------------------ Navigation ------------------------ //
  void _scheduleNavigateOnce() {
    if (_navDone || _navTimer != null) return;
    _navTimer = Timer(Duration(seconds: splashScreenSeconds), () {
      _navTimer = null;
      if (!_navDone) navigateBasedOnLogin();
    });
  }

  void _markNavDone() {
    _navDone = true;
    _navTimer?.cancel();
    _navTimer = null;
  }

  void _goHome() {
    _markNavDone();
    _auth.stopAuthentication();
    Get.offNamedUntil('/home', ModalRoute.withName('toNewHome'));
  }

  void _goLogin() {
    _markNavDone();
    _auth.stopAuthentication();
    Get.offNamedUntil('/login', ModalRoute.withName('toNewestLogin'), arguments: [creatAccountChoice.value]);
  }

  void navigateBasedOnLogin() async {
    final authToken = presistentData.getAuthToken();

    if (authToken != null && authToken.isNotEmpty) {
      if (activeLocalAuth.isTrue) {
        final status = await _handleAuthentication();

        if (status == LocalAuthStatus.success) {
          _goHome();
          return;
        }

        if (status == LocalAuthStatus.notAvailable || status == LocalAuthStatus.notEnrolled) {
          // Disable local auth gracefully and proceed
          activeLocalAuth.value = false;
          presistentData.writeLocalAuth(false);
          _goHome();
          return;
        }

        // user canceled / lockout / error -> go login
        _goLogin();
        return;
      } else {
        _goHome();
        return;
      }
    }

    // No token -> onboarding or login
    if (isFirstTime()) {
      Get.offNamedUntil('/onboarding', ModalRoute.withName('toNewestLogin'));
    } else {
      Get.offNamedUntil('/login', ModalRoute.withName('toNewestLogin'), arguments: [creatAccountChoice.value]);
    }

    // if (isThereNewUpdate.value) _showUpdateDialog();
  }

  // ------------------------ Local Auth ------------------------ //
  static Future<bool> hasBiometrics() async {
    try {
      return await _auth.canCheckBiometrics;
    } on PlatformException {
      return false;
    }
  }

  static Future<List<BiometricType>> getBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException {
      return <BiometricType>[];
    }
  }

  Future<bool> authenticate() async {
    final isAvailable = await hasBiometrics();
    if (!isAvailable) return false;
    try {
      return await _auth.authenticate(
        localizedReason: Platform.isIOS ? 'Use Face ID to unlock FundBucks' : 'Scan your fingerprint',
        options: AuthenticationOptions(
          useErrorDialogs: true,
          stickyAuth: Platform.isAndroid ? true : false, // avoid repeated prompts on iOS
          biometricOnly: false,
        ),
      );
    } on PlatformException catch (e) {
      debugPrint('local_auth error: ${e.code} ${e.message}');
      return false;
    }
  }

  static Future<LocalAuthStatus> _tryLocalAuth({bool preferBiometrics = true}) async {
    try {
      final supported = await _auth.isDeviceSupported();
      if (!supported) return LocalAuthStatus.notAvailable;

      final canCheck = await _auth.canCheckBiometrics;
      final bios = canCheck ? await _auth.getAvailableBiometrics() : <BiometricType>[];
      final hasBio = bios.isNotEmpty;

      final ok = await _auth.authenticate(
        localizedReason: Platform.isIOS ? 'Use Face ID to unlock FundBucks' : 'Unlock FundBucks',
        options: AuthenticationOptions(
          biometricOnly: preferBiometrics && hasBio,
          useErrorDialogs: true,
          stickyAuth: Platform.isAndroid ? true : false,
          sensitiveTransaction: true,
        ),
      );

      return ok ? LocalAuthStatus.success : LocalAuthStatus.userCanceled;
    } on PlatformException catch (e) {
      final code = (e.code).toLowerCase();
      if (code.contains('notavailable')) return LocalAuthStatus.notAvailable;
      if (code.contains('notenrolled') || code.contains('passcodenotset')) return LocalAuthStatus.notEnrolled;
      if (code.contains('lockedout')) return LocalAuthStatus.lockedOut;
      if (code.contains('permanentlylockedout')) return LocalAuthStatus.permanentlyLockedOut;
      return LocalAuthStatus.error;
    } catch (_) {
      return LocalAuthStatus.error;
    }
  }

  Future<LocalAuthStatus> _handleAuthentication({int tries = 1}) async {
    if (_authInProgress) return LocalAuthStatus.userCanceled; // ignore duplicates
    _authInProgress = true;
    try {
      LocalAuthStatus last = LocalAuthStatus.error;
      for (int i = 0; i <= tries; i++) {
        last = await _tryLocalAuth(preferBiometrics: true);
        if (last == LocalAuthStatus.success) return last;

        if (last == LocalAuthStatus.notEnrolled) {
          last = await _tryLocalAuth(preferBiometrics: false);
          if (last == LocalAuthStatus.success) return last;
        }

        if (last == LocalAuthStatus.userCanceled ||
            last == LocalAuthStatus.lockedOut ||
            last == LocalAuthStatus.permanentlyLockedOut ||
            last == LocalAuthStatus.notAvailable) {
          break;
        }
      }
      return last;
    } finally {
      _authInProgress = false;
    }
  }
}
