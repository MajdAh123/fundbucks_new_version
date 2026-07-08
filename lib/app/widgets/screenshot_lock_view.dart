import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

/// Shown when a screenshot is detected on iOS. The screenshot itself can't be
/// blocked (no such API exists on iOS), so this covers the app immediately
/// afterwards and requires the user to re-authenticate before continuing.
class ScreenshotLockView extends StatefulWidget {
  const ScreenshotLockView({super.key});

  @override
  State<ScreenshotLockView> createState() => _ScreenshotLockViewState();
}

class _ScreenshotLockViewState extends State<ScreenshotLockView> {
  final _auth = LocalAuthentication();
  bool _authenticating = false;

  Future<void> _unlock() async {
    if (_authenticating) return;
    setState(() => _authenticating = true);
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final unlocked = canCheck &&
          await _auth.authenticate(
            localizedReason: 'unlock_to_continue'.tr,
            options: const AuthenticationOptions(
              useErrorDialogs: true,
              stickyAuth: true,
            ),
          );
      if (unlocked && mounted) {
        Get.back();
      }
    } on PlatformException {
      // Leave the lock screen up; the user can retry.
    } finally {
      if (mounted) setState(() => _authenticating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, color: Colors.white, size: 56.sp),
                  SizedBox(height: 20.h),
                  Text(
                    'screenshot_detected_title'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'screenshot_detected_message'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 28.h),
                  ElevatedButton(
                    onPressed: _authenticating ? null : _unlock,
                    child: _authenticating
                        ? SizedBox(
                            width: 18.sp,
                            height: 18.sp,
                            child: const CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : Text('unlock_to_continue'.tr),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
