import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

class IpService {
  /// First non-loopback IPv4 (local/internal).
  static Future<String?> internalIP() async {
    try {
      final ifs = await NetworkInterface.list(
        includeLoopback: false,
        type: InternetAddressType.IPv4,
      );
      for (final i in ifs) {
        for (final a in i.addresses) {
          if (!a.isLoopback && a.type == InternetAddressType.IPv4) {
            return a.address;
          }
        }
      }
    } catch (_) {}
    return null;
  }

  /// Public IP (external). Tries multiple endpoints for reliability.
  static Future<String?> externalIP() async {
    final dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 8),
    ));
    final urls = <String>[
      'https://api64.ipify.org?format=json',
      'https://api.ipify.org?format=json',
      'https://ifconfig.me/all.json',
    ];
    for (final url in urls) {
      try {
        final r = await dio.get(url);
        if (r.data is Map && r.data['ip'] is String) {
          return r.data['ip'] as String;
        }
        if (r.data is Map && r.data['ip_addr'] is String) { // ifconfig.me fallback
          return r.data['ip_addr'] as String;
        }
      } catch (_) {
        // try next
      }
    }
    return null;
  }

  /// wifi / mobile / ethernet / bluetooth / vpn / none
  static Future<String> networkType() async {
    try {
      final res = await Connectivity().checkConnectivity();
      return switch (res) {
        ConnectivityResult.wifi => 'wifi',
        ConnectivityResult.mobile => 'mobile',
        ConnectivityResult.ethernet => 'ethernet',
        ConnectivityResult.bluetooth => 'bluetooth',
        ConnectivityResult.vpn => 'vpn',
        _ => 'none',
      };
    } catch (_) {
      return 'unknown';
    }
  }

  /// Handy: prefer external IP, fallback to internal.
  static Future<String?> bestIP() async {
    return await externalIP() ?? await internalIP();
  }
}
