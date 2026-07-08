import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fundbucks/app/modules/home/providers/auth_provider.dart';
import 'package:fundbucks/app/widgets/snack_Bar_Awesome_widget.dart';
import 'package:get/get.dart';

// ⬇️ adjust these imports to your project paths
import 'package:fundbucks/app/utils/utils.dart'; // for SnackBarWidgetAwesome*
import 'package:fundbucks/app/data/data.dart';   // where PresistentData lives


class PushService extends GetxService {
  final FirebaseMessaging _fbm = FirebaseMessaging.instance;

  // Resolve your app dependencies through GetX (or pass them via ctor if you prefer)
  final PresistentData _presistentData = Get.find<PresistentData>();
  final AuthProvider _authProvider = Get.find<AuthProvider>();

  StreamSubscription<String>? _tokenSub;

  /// Call once at startup (after Firebase.initializeApp()).
  Future<PushService> init({bool verbose = false}) async {
    await _requestPermission(verbose: verbose);
    await syncTokenIfReady(verbose: verbose);
    _listenTokenRefresh(verbose: verbose);
    return this;
  }

  /// Manually trigger a token sync any time (e.g., after login).
  Future<void> syncTokenIfReady({bool verbose = false}) async {
    try {
      // iOS: ensure APNs token exists before getToken()
      if (Platform.isIOS) {
        final apns = await _waitForApnsToken(timeout: const Duration(seconds: 10));
        if (apns == null) {
          if (verbose) {
            SnackBarWidgetAwesomeWarning("Notifications", "Waiting for APNs… will auto-update when ready.");
          }
          return; // On iOS we’ll rely on onTokenRefresh soon after APNs arrives
        }
      }

      final token = await _fbm.getToken();
      if (token == null || token.isEmpty) {
        if (verbose) {
          SnackBarWidgetAwesomeWarning("Notifications", "Token not ready yet… will auto-update.");
        }
        return;
      }
      await _persistAndSendToken(token, verbose: verbose);
    } catch (e) {
      if (verbose) SnackBarWidgetAwesomeError("FCM Error", e.toString());
    }
  }

  /// Show the token and push it to server on demand (your original `updateToken()` use-case).
  Future<void> updateToken({bool verbose = true}) async {
    await syncTokenIfReady(verbose: verbose);
  }

  /// Clean up (optional if app lifetime == service lifetime).
  @override
  void onClose() {
    _tokenSub?.cancel();
    super.onClose();
  }

  // ----------------- Internals -----------------

  Future<void> _requestPermission({bool verbose = false}) async {
    final settings = await _fbm.requestPermission(alert: true, badge: true, sound: true);
    if (settings.authorizationStatus == AuthorizationStatus.denied && verbose) {
      SnackBarWidgetAwesomeWarning("Notifications", "Permission denied by user.");
    }
  }

  void _listenTokenRefresh({bool verbose = false}) {
    _tokenSub ??= _fbm.onTokenRefresh.listen((token) {
      _persistAndSendToken(token, verbose: verbose);
    });
  }

  Future<String?> _waitForApnsToken({Duration timeout = const Duration(seconds: 8)}) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      final apns = await _fbm.getAPNSToken();
      if (apns != null && apns.isNotEmpty) return apns;
      await Future.delayed(const Duration(milliseconds: 400));
    }
    return null;
  }

  Future<void> _persistAndSendToken(String token, {bool verbose = false}) async {
    if (verbose) {
      print('FCM Token: $token');
      SnackBarWidgetAwesomeWarning("FCM Token", token);
    }

    // Save locally
    _presistentData.writeFcmToken(token);

    // Send to backend
    final res = await _authProvider.update_tokenUser({"fcm_token": token});
    if (res.statusCode == 200) {
      if (verbose) SnackBarWidgetAwesome("Done", "Token has been successfully updated");
    } else {
      final msg = res.statusText ?? res.statusCode?.toString() ?? "Unknown";
      if (verbose) SnackBarWidgetAwesomeError("Error", "Not Updated: $msg");
    }
  }
}
