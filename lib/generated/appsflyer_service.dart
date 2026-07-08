import 'dart:developer';
import 'dart:io';

import 'package:appsflyer_sdk/appsflyer_sdk.dart';

class AppsFlyerService {
  final AppsFlyerOptions options = AppsFlyerOptions(
    afDevKey: 'TCVM5ETERvE937YUfeCG4K',
    appId: Platform.isAndroid ? 'com.fundbucks.app' : "id6449863528",
    showDebug: true,
  );

  late AppsflyerSdk _appsflyerSdk;

  void initSdk() {
    try {
      _appsflyerSdk = AppsflyerSdk(options);

      _appsflyerSdk.onInstallConversionData((data) {
        log('AppsFlyer install conversion data: $data');
      });

      _appsflyerSdk.onAppOpenAttribution((data) {
        log('AppsFlyer app open attribution: $data');
      });

      _appsflyerSdk.initSdk(
        registerConversionDataCallback: true,
        registerOnAppOpenAttributionCallback: true,
        registerOnDeepLinkingCallback: true,
      );
    } catch (e) {
      log('Failed to initialize AppsFlyer SDK: $e');
    }
  }
}
