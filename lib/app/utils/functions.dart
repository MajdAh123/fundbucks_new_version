import 'dart:developer';
import 'dart:io';
import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:persian_number_utility/persian_number_utility.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:intl/intl.dart';

import '../widgets/snack_Bar_Awesome_widget.dart';

class Functions {
  static final player = AudioPlayer();

  static getTranslate({required String enValue, required String arValue}) =>
      Get.locale?.languageCode.compareTo('ar') == 0 ? arValue : enValue;

  static getTranslateWallet({
    required String lan,
    required String arValue,
  }) {
    if (lan.compareTo('ar') == 0) {
      if (arValue.compareTo("دخل شهري") == 0 ||
          arValue.compareTo("Fixed Income") == 0) {
        return "دخل شهري";
      } else if (arValue.compareTo("عوائد مرنة") == 0 ||
          arValue.compareTo("Flexible") == 0) {
        return "عوائد مرنة";
      } else if (arValue.compareTo("نمو تراكمي") == 0 ||
          arValue.compareTo("Growth") == 0) {
        return "نمو تراكمي";
      } else if (arValue.compareTo("متحفظة") == 0 ||
          arValue.compareTo("Conservative") == 0) {
        return "متحفظة";
      }
    } else {
      if (arValue.compareTo("دخل شهري") == 0 ||
          arValue.compareTo("Fixed Income") == 0) {
        return "Fixed Income";
      } else if (arValue.compareTo("عوائد مرنة") == 0 ||
          arValue.compareTo("Flexible") == 0) {
        return "Flexible";
      } else if (arValue.compareTo("نمو تراكمي") == 0 ||
          arValue.compareTo("Growth") == 0) {
        return "Growth";
      } else if (arValue.compareTo("متحفظة") == 0 ||
          arValue.compareTo("Conservative") == 0) {
        return "Conservative";
      }
      return arValue;
    }
  }

  static showSnackBar(String title, String message) {}

  static String FormatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Locale-aware money formatter without symbol.
  /// - Uses current GetX locale if none provided.
  /// - Always shows 2 decimals (same as previous money_formatter.nonSymbol).
  static String moneyFormat(
    String price, {
    String? locale,
    int decimalDigits = 2,
  }) {
    double p;
    try {
      p = double.parse(price);
    } catch (_) {
      p = 0;
    }

    if (p == 0) {
      return '00.00';
    }

    final loc = locale ?? Get.locale?.toString();
    final f = NumberFormat.decimalPattern(loc);
    f.minimumFractionDigits = decimalDigits;
    f.maximumFractionDigits = decimalDigits;
    return f.format(p);
  }

  static String getUserAvatar(String avatar) {
    return EndPoints.userAvatarUrl() + avatar;
  }

  static String getwalletIcon(int? wallet) {
    if (wallet == null ) {
      return "assets/images/png/wallet/Dollar.png";
    }
    // if (wallet.compareTo("دخل شهري") == 0 ||
    //     wallet.compareTo("Fixed Income") == 0) {
    //   return "assets/images/png/wallet/Dollar.png";
    // }
    // if (wallet.compareTo("عوائد مرنة") == 0 ||
    //     wallet.compareTo("Flexible") == 0) {
    //   return "assets/images/png/wallet/shuffle.png";
    // }
    // if (wallet.compareTo("نمو تراكمي") == 0 ||
    //     wallet.compareTo("Growth") == 0) {
    //   return "assets/images/png/wallet/Growth.png";
    // }
    // if (wallet.compareTo("متحفظة") == 0 ||
    //     wallet.compareTo("Conservative") == 0) {
    //   return "assets/images/png/wallet/Shield Eye.png";
    // }
     if (wallet==4) {
      return "assets/images/png/wallet/Dollar.png";
    }
    if (wallet==7) {
      return "assets/images/png/wallet/shuffle.png";
    }
    if (wallet==5) {
      return "assets/images/png/wallet/Growth.png";
    }
    if (wallet==6) {
      return "assets/images/png/wallet/Shield Eye.png";
    }
    return "assets/images/png/wallet/Dollar.png";
  }

  static Color getwalletColor(int? wallet) {
    if (wallet == null) {
      return ThemeController.to.getIsDarkMode ? Colors.white : Colors.black;
    }
     if (wallet==4) {
      return fixedIncomeWallet;
    }
    if (wallet==7) {
      return flexibleWallet;
    }
    if (wallet==5) {
      return growthWallet;
    }
    if (wallet==6) {
      return conservativeWallet;
    }
    // if (wallet.compareTo("دخل شهري") == 0 ||
    //     wallet.compareTo("Fixed Income") == 0) {
    //   return fixedIncomeWallet;
    // }
    // if (wallet.compareTo("عوائد مرنة") == 0 ||
    //     wallet.compareTo("Flexible") == 0) {
    //   return flexibleWallet;
    // }
    // if (wallet.compareTo("نمو تراكمي") == 0 ||
    //     wallet.compareTo("Growth") == 0) {
    //   return growthWallet;
    // }
    // if (wallet.compareTo("متحفظة") == 0 ||
    //     wallet.compareTo("Conservative") == 0) {
    //   return conservativeWallet;
    // }
    return ThemeController.to.getIsDarkMode ? Colors.white : Colors.black;
  }

  static String formatPercent(double number) {
    if (number == 0) {
      return '00.00';
    }
    int decimalPlaces = number.toString().split(".").length > 1
        ? number.toString().split(".")[1].length
        : 0;
    return number.toStringAsFixed(decimalPlaces > 2 ? 2 : decimalPlaces);
  }

  static String maskString(String? s) {
    if (s == null) {
      return '';
    }
    return '****** ' + s.substring(s.length > 4 ? s.length - 4 : s.length);
  }

  static String fullname(String? firstname, String? lastname) {
    return (firstname ?? '') + ' ' + (lastname ?? '');
  }

  static String getCurrency([User? user, String? currency, bool space = true]) {
    log("User: ${user?.currency}");
    if (user == null && currency == null) {
      return '\$' + (space ? ' ' : '');
    }

    if (currency != null) {
      return currency + (space ? ' ' : '');
    }

    if (user == null) {
      return '\$' + (space ? ' ' : '');
    }

    if (user.currency == null) {
      return '\$' + (space ? ' ' : '');
    }

    return '${user.currency?.currencySign}' + (space ? ' ' : '');
  }

  static String getAmountOperation(
      num amount, num dollarAmount, String? currency) {
    if (currency == null) {
      return '\$ ' + moneyFormat(dollarAmount.toString());
    }
    return currency + ' ' + moneyFormat(amount.toString());
  }

  static String getAmountReport(double amount, String? currency) {
    if (currency == null) {
      return Get.locale?.languageCode.compareTo('ar') == 0
          ? moneyFormat(amount.toString()) + ' \$'
          : '\$ ' + moneyFormat(amount.toString());
    }
    return Get.locale?.languageCode.compareTo('ar') == 0
        ? moneyFormat(amount.toString()) + ' ${currency}'
        : '${currency} ' + moneyFormat(amount.toString());
  }

  static String getLatestMessage(bool isAdmin, String message) {
    return isAdmin ? message : 'latest_message'.trParams({'message': message});
  }

  static requestFilePermission() async {
    // Check for relevant permissions.
    if (Platform.isIOS) {
      bool photos = await Permission.photos.status.isGranted;
      if (photos) {
        return true;
      } else {
        return await Permission.photos.request().isGranted;
      }
    } else {
      bool storage = true;
      bool videos = true;
      bool photos = true;

      // Only check for storage < Android 13
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        print('sdk > 33');
        videos = await Permission.videos.status.isGranted;
        photos = await Permission.photos.status.isGranted;

        if (await Permission.videos.isPermanentlyDenied ||
            await Permission.photos.isPermanentlyDenied) {
          openAppSettings();
        }
      } else {
        storage = await Permission.storage.status.isGranted;
        if (await Permission.storage.isPermanentlyDenied) {
          openAppSettings();
        }
      }

      if (storage && videos && photos) {
        return true;
      } else {
        print('request per');
        return await Permission.videos.request().isGranted &&
            await Permission.photos.request().isGranted;
      }
    }
  }

  static Future<bool> androidSdkAbove33() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    if (androidInfo.version.sdkInt >= 33) {
      return true;
    }
    return false;
  }

  static Future<void> downloadFile(String url, {bool isPdf = false}) async {
    // ✅ Request storage permission
    final status = await Permission.storage.request();
    if (!status.isGranted) {
      SnackBarWidgetAwesome('fail'.tr, 'must_accept_permission'.tr);
      return;
    }

    try {
      // ✅ Use path_provider to get Downloads folder path
      Directory? dir;
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
        if (!await dir.exists()) dir = await getExternalStorageDirectory();
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      if (dir == null) {
        SnackBarWidgetAwesome('fail'.tr, 'cannot_find_directory'.tr);
        return;
      }

      // ✅ Generate file name
      String fileName = url.split('/').last;
      String pdfName = '${idGenerator()}.pdf';
      String saveName = isPdf ? pdfName : fileName;
      String savePath = '${dir.path}/$saveName';

      // ✅ Delete existing file if any
      final file = File(savePath);
      if (await file.exists()) await file.delete();

      // ✅ Show "downloading" notification
      SnackBarWidgetAwesome('downloading'.tr, 'downloading_in_progress'.tr);

      // ✅ Download with Dio
      await Dio().download(url, savePath, onReceiveProgress: (received, total) {
        if (total != -1) {
          print('${(received / total * 100).toStringAsFixed(0)}%');
        }
      });

      // ✅ Success notification
      SnackBarWidgetAwesome(
          'success'.tr, isPdf ? 'pdf_saved'.tr : 'photo_saved'.tr);
      print("✅ File saved to: $savePath");
    } on DioError catch (e) {
      print('❌ Dio Error: $e');
      SnackBarWidgetAwesome('fail'.tr, 'something_happened'.tr);
    } on FileSystemException catch (e) {
      print('❌ File Error: $e');
      SnackBarWidgetAwesome('fail'.tr, 'file_system_error'.tr);
    } catch (e) {
      print('❌ Unknown Error: $e');
      SnackBarWidgetAwesome('fail'.tr, 'something_happened'.tr);
    }
  }

  static Future<int> deleteFile(File file) async {
    try {
      print(await file.delete());
      print('deleted file');
      return 1;
    } catch (e) {
      return 0;
    }
  }

  static String idGenerator() {
    final now = DateTime.now();
    return now.microsecondsSinceEpoch.toString();
  }

  static void playSendButtonSound() {
    player.play(AssetSource('sounds/send-click.wav'));
  }

  static void playMessagePopUpSound() {
    player.play(AssetSource('sounds/message-pop.mp3'));
  }

  static String reverseText(String text) {
    final chars = text.split('');
    return chars.reversed.join('');
  }

  static String getDateStyle() {
    return Get.locale?.languageCode.compareTo('ar') == 0
        ? 'yyyy/MM/dd'
        : 'dd/MM/yyyy';
  }

  static EdgeInsets getSpacingBasedOnLang(value) {
    return Get.locale?.languageCode.compareTo('ar') == 0
        ? EdgeInsets.only(left: value)
        : EdgeInsets.only(right: value);
  }

  static bool isMobileNumberValid(String? phoneNumber) {
    final frPhone = PhoneNumber.parse(phoneNumber ?? '');
    print(frPhone.isValid(type: PhoneNumberType.mobile));
    // NOTE: This previously returned the negation.
    return frPhone.isValid(type: PhoneNumberType.mobile);
  }
}

String replaceFarsiNumber(String input) {
  const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '.', '.'];
  const farsi = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹', ',', '٫'];

  for (int i = 0; i < english.length; i++) {
    input = input.replaceAll(farsi[i], english[i]);
  }

  return input;
}

bool isValidNumber(String input) {
  RegExp reg = RegExp(r'^-?\d*\.?\d*$');
  return reg.hasMatch(input);
}

class DigitPersianFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String persianInput = newValue.text.toEnglishDigit();
    if (newValue.text.contains(',') || newValue.text.contains('٫')) {
      persianInput = replaceFarsiNumber(persianInput);
    }
    int selectionIndex = newValue.selection.end;
    return newValue.copyWith(
      text: persianInput.toString(),
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}
