import 'package:flutter/services.dart';

class ScreenshotProtectionService {
  static const MethodChannel _channel =
      MethodChannel('com.fundbuckss.security');

  /// Called when the native side reports the user took a screenshot
  /// (iOS only — Android's FLAG_SECURE blocks the screenshot outright,
  /// so there is nothing to detect there).
  static void Function()? onScreenshotTaken;

  static void init() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'screenshotTaken') {
        onScreenshotTaken?.call();
      }
    });
  }

  static Future<void> enableScreenshotProtection() async {
    try {
      await _channel.invokeMethod('enableScreenshotProtection');
    } on PlatformException catch (e) {
      print("Failed to enable screenshot protection: ${e.message}");
    }
  }

  static Future<void> disableScreenshotProtection() async {
    try {
      await _channel.invokeMethod('disableScreenshotProtection');
    } on PlatformException catch (e) {
      print("Failed to disable screenshot protection: ${e.message}");
    }
  }
}