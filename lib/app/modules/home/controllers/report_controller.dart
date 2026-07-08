import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/snack_Bar_Awesome_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/bi.dart';
import 'package:intl/intl.dart' as intl;
import 'package:timezone/standalone.dart' as tz;
import 'package:fundbucks/app/modules/home/providers/report_provider.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
// import 'package:open_file/open_file.dart';
// import 'package:open_filex/open_filex.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_filex/open_filex.dart';

import 'package:printing/printing.dart';

class ReportController extends GetxController {
  final ReportProvider reportProvider;
  ReportController({
    required this.reportProvider,
  });

  final ScrollController scrollController = ScrollController();

  var isLoading = false.obs;

  final fromTextEditingController = TextEditingController().obs;
  final toTextEditingController = TextEditingController().obs;

  final homeController = Get.find<HomeController>();

  var reportList = <InvestmentReport>[].obs;

  var startDate = ''.obs;
  var endDate = ''.obs;

  var totalDeposits = 0.0.obs;
  var totalWithdraws = 0.0.obs;

  var startInvestment = 0.0.obs;
  var endInvestment = 0.0.obs;

  var investmentDifference = 0.0.obs;

  var investmentPercent = 0.0.obs;

  void setStartDate(String value) => startDate.value = value;
  String getStartDate() => startDate.value;

  void setEndDate(String value) => endDate.value = value;
  String getEndDate() => endDate.value;

  void setTotalDeposits(double value) => totalDeposits.value = value;
  double getTotalDeposits() => totalDeposits.value;

  void setTotalWithdraws(double value) => totalWithdraws.value = value;
  double getTotalWithdraws() => totalWithdraws.value;

  void setStartInvestment(double value) => startInvestment.value = value;
  double getStartInvestment() => startInvestment.value;

  void setEndInvestment(double value) => endInvestment.value = value;
  double getEndInvestment() => endInvestment.value;

  void setInvestmentDifference(double value) =>
      investmentDifference.value = value;
  double getInvestmentDifference() => investmentDifference.value;

  void setInvestmentPercent(double value) => investmentPercent.value = value;
  double getInvestmentPercent() => investmentPercent.value;

  bool getIfInvestmentPositive() =>
      getInvestmentDifference() < 0 ? false : true;

  TextEditingController getFromTextEditingController() =>
      fromTextEditingController.value;
  TextEditingController getToTextEditingController() =>
      toTextEditingController.value;

  void setIsLoading(bool isLoading) => this.isLoading.value = isLoading;
  bool getIsLoading() => isLoading.value;

  var fromDateError = ''.obs;
  var toDateError = ''.obs;
  void setReportList(value) => reportList.value = value;
  List<InvestmentReport> getReportList() => reportList;

  String getUserCurrency() {
    return homeController.getUser()?.currency?.currencySign ?? '';
  }

  RxInt currentIndex = 0.obs;
  void setCurrentIndex(int index) => currentIndex.value = index;
  int getCurrentIndex() => currentIndex.value;

  void toggleCurrentIndex(int index) {
    setCurrentIndex(index);
  }

  // final exportDelegate = ExportDelegate();

// Future<Directory> _getSafeSaveDir() async {
//   if (Platform.isIOS || Platform.isMacOS) {
//     return await getApplicationDocumentsDirectory(); // iOS/macOS safe
//   }
//   if (Platform.isAndroid) {
//     // Prefer Downloads if available; fall back to external or app docs.
//     final dl = await getDownloadsDirectory();
//     if (dl != null) return dl;

//     final ext = await getExternalStorageDirectory();
//     if (ext != null) return ext;
//   }
//   // Fallback for other platforms
//   return await getApplicationDocumentsDirectory();
// }

  Future<Directory> _getSafeSaveDir() async {
    if (Platform.isIOS || Platform.isMacOS)
      return getApplicationDocumentsDirectory();
    if (Platform.isAndroid) {
      final dl = await getDownloadsDirectory();
      if (dl != null) return dl;
      final ext = await getExternalStorageDirectory();
      if (ext != null) return ext;
    }
    return getApplicationDocumentsDirectory();
  }

  /// Nice blue (Material 500-ish)
  // final PdfColor _mainBlue = PdfColor(25 / 255, 118 / 255, 210 / 255);
PdfColor pdfColorFromFlutter(Color c) =>
    PdfColor(c.red / 255.0, c.green / 255.0, c.blue / 255.0);
  Future<void> exportReportPdf() async {
    // --- i18n toggles ---
    final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
    final pw.TextDirection dir_ =
        isAr ? pw.TextDirection.rtl : pw.TextDirection.ltr;
    // final _t = _strings(isAr); // labels

    // --- Assets (fonts + logo) ---
    const _kArabicFontRegular = "assets/fonts/Tajawal/Tajawal-Regular.ttf";
    const _kArabicFontBold = "assets/fonts/Tajawal/Tajawal-Bold.ttf";
    const _kLogoPath = "assets/images/png/splashUpdated.png";
String handelMonthly(String value) {
  if(value == "دخل شهري"){
    return "دخل شهر";
  }
  return value;
}

String handelMonthlyEnd(String value) {
  if(value == "دخل شهري"){
    return "ي";
  }
  return "";
}
    setIsLoading(true);
    try {
      final arabicRegData = await rootBundle.load(_kArabicFontRegular);
      final arabicBoldData = await rootBundle.load(_kArabicFontBold);
      final fontBase = pw.Font.ttf(arabicRegData);
      final fontBold = pw.Font.ttf(arabicBoldData);

      final logoBytes = await rootBundle.load(_kLogoPath);
      final logo = pw.MemoryImage(logoBytes.buffer.asUint8List());

      final reportList = getReportList();
      if (reportList.isEmpty) {
        SnackBarWidgetAwesomeError('error_'.tr, 'no_reports_found'.tr);
        return;
      }

      final pdf = pw.Document();

      // Theme with base/bold fonts
      pw.PageTheme pageTheme() => pw.PageTheme(
            margin: const pw.EdgeInsets.fromLTRB(24, 24, 24, 32),
            theme: pw.ThemeData.withFont(base: fontBase, bold: fontBold),
          );

      // Header bar
      pw.Widget header() => pw.Container(
            decoration: pw.BoxDecoration(
              color: pdfColorFromFlutter(mainColor),
              borderRadius: pw.BorderRadius.circular(12),
            ),
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.ClipRRect(
                  // horizontalRadius: 8,
                  // verticalRadius: 8,
                  child: pw.Image(logo, width: 140, height: 40),
                ),
                pw.SizedBox(width: 10),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: isAr
                        ? pw.CrossAxisAlignment.end
                        : pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'report_title'.tr,
                        textDirection: dir_,
                        style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 18,
                            color: PdfColors.white),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        'report_subtitle'.tr,
                        textDirection: dir_,
                        style: pw.TextStyle(
                            font: fontBase,
                            fontSize: 10,
                            color: PdfColors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
pw.Widget userInfo() => pw.Container(
            margin: const pw.EdgeInsets.only(top: 10),
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey300,
              borderRadius: pw.BorderRadius.circular(10),
            ),
            child: pw.Column(
              children: [
                pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  '${'account_holder'.tr}: ${(homeController.getUser()?.firstname ?? '') + " "+(homeController.getUser()?.lastname ??'')}',
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBase),
                ),
                pw.Text(
                  '${'account_id'.tr}: ${homeController.getUser()?.account_number.toString()??''}',
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBase),
                ),
              ],
            ),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  '${'wallet_type'.tr}: ${handelMonthly(Functions.getTranslateWallet(
                                  lan: Get.locale?.languageCode ?? 'en',
                                  arValue: Get.find<AccountController>().getPortfolioSelect()!,
                                ))}',
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBold),
                ),
                pw.SizedBox(width: 10),
                pw.Container(width: 10,height: 10,decoration: pw.BoxDecoration(
                  color:pdfColorFromFlutter(Functions.getwalletColor(homeController.getActivePlan_id())) ,
                  // borderRadius: pw.BorderRadius.circular(20)
                  shape: pw.BoxShape.circle,
                  )
                ),
                
                // pw.Text(
                //   '${'account_id'.tr}: ${homeController.getUser()?.account_number.toString()??''}',
                //   textDirection: dir_,
                //   style: pw.TextStyle(font: fontBase),
                // ),
              ],
            ),
              ]
              
            )
          );

      // KPI strip
      pw.Widget kpiBand() => pw.Container(
            margin: const pw.EdgeInsets.only(top: 10),
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey200,
              borderRadius: pw.BorderRadius.circular(10),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  '${'records_count'.tr}: ${reportList.length}',
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBold),
                ),
                pw.Text(
                  '${'created_at'.tr}: ${_fmtDate(DateTime.now(), isAr)}',
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBase),
                ),
              ],
            ),
          );

      // Table headers (5 columns)
      final headers = <String>[
        'notes'.tr,
        'return_value_'.tr,
        'return_percent'.tr,
        'to_'.tr,
        'from_'.tr,
      ];

      // Table rows
      final data = reportList.map<List<String>>((e) {
        final rp = (e.returnPercent ?? 0).toStringAsFixed(2);
        final toStr = intl.DateFormat('yyyy-MM-dd', isAr ? 'ar' : 'en')
            .format(e.to ?? DateTime.now());
        final fromStr = intl.DateFormat('yyyy-MM-dd', isAr ? 'ar' : 'en')
            .format(e.from ?? DateTime.now());

        // Keep your extra numbers under dates (newline)
        final toCell = '$toStr\n${e.totalValue?.toDouble().toStringAsFixed(2) ?? ''}\$';
        final fromCell = '$fromStr\n${e.balance?.toDouble().toStringAsFixed(2) ?? ''}\$';
        if (isAr) {
          return [
            (e.notes ?? '').toString(),
            ("${e.returnValue?.toDouble().toStringAsFixed(2)??"" } \$"),
            '$rp %',
            toCell,
            fromCell,
          ];
        } else {
          return [
            (e.notes ?? '').toString(),
             ("${e.returnValue?.toDouble().toStringAsFixed(2)??"" } \$"),
            // (e.returnValue?.toDouble().toStringAsFixed(2) ?? '' + '\$'),
            '$rp %',
            toCell,
            fromCell,
          ].reversed.toList();
        }
      }).toList();
      // Table widget
      pw.Widget dataTable() => pw.Container(
            margin: const pw.EdgeInsets.only(top: 14),
            child: pw.Table.fromTextArray(
              headers: isAr ? headers : headers.reversed.toList(),
              data: data,
              // RTL/LTR alignment
              cellAlignment:
                  isAr ? pw.Alignment.centerRight : pw.Alignment.centerLeft,
              headerAlignment:
                  isAr ? pw.Alignment.centerRight : pw.Alignment.centerLeft,

              // Header styles
              headerStyle: pw.TextStyle(
                  font: fontBold, color: PdfColors.white, fontSize: 11),
              headerDecoration: pw.BoxDecoration(
                color: pdfColorFromFlutter(mainColor),
                borderRadius: const pw.BorderRadius.only(
                  topLeft: pw.Radius.circular(8),
                  topRight: pw.Radius.circular(8),
                ),
              ),

              // Rows
              rowDecoration: pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                ),
              ),
              cellStyle: pw.TextStyle(font: fontBase, fontSize: 10),
              cellPadding:
                  const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              oddRowDecoration: pw.BoxDecoration(color: PdfColors.grey100),

              // Column widths (fix: match 5 columns -> 0..4)
              columnWidths: {
                0: pw.FlexColumnWidth(isAr ? 3 : 1.2), // notes wider
                1: pw.FlexColumnWidth(1.5),
                2: pw.FlexColumnWidth(1.5),
                3: pw.FlexColumnWidth(1.2),
                4: pw.FlexColumnWidth(isAr ? 1.2 : 3),
              },
            ),
          );

      // Footer
      pw.Widget footer(pw.Context ctx) => pw.Container(
            padding: const pw.EdgeInsets.only(top: 8),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  '${'created_at'.tr}: ${_fmtDate(DateTime.now(), isAr)}',
                  textDirection: dir_,
                  style: pw.TextStyle(
                      font: fontBase, fontSize: 9, color: PdfColors.grey700),
                ),
                pw.Text(
                  '${'page'.tr}: ${ctx.pageNumber} / ${ctx.pagesCount}',
                  textDirection: dir_,
                  style: pw.TextStyle(
                      font: fontBase, fontSize: 9, color: PdfColors.grey700),
                ),
              ],
            ),
          );

      // Optional summary
      pw.Widget summaryCard() {
        final totalBalance =
            reportList.fold<num>(0, (sum, e) => sum + (e.balance ?? 0));
        final totalValue =
            reportList.fold<num>(0, (sum, e) => sum + (e.returnValue ?? 0));
        return pw.Container(
          padding: const pw.EdgeInsets.all(14),
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
            borderRadius: pw.BorderRadius.circular(12),
            border: pw.Border.all(color: PdfColors.grey300, width: 0.8),
            boxShadow: [
              pw.BoxShadow(
                  color: PdfColors.grey300, blurRadius: 6, spreadRadius: 1)
            ],
          ),
          child: pw.Column(
            crossAxisAlignment:
                !isAr ? pw.CrossAxisAlignment.end : pw.CrossAxisAlignment.start,
            children: [
              pw.Text('summary'.tr,
                  textDirection: dir_,
                  style: pw.TextStyle(font: fontBold, fontSize: 14)),
              pw.SizedBox(height: 10),
              pw.Column(
                children: 
                [
                  pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('${'from_'.tr}: ${fromTextEditingController.value.text}',
                      textDirection: dir_, style: pw.TextStyle(font: fontBase)),
                  pw.Text('${'to_'.tr}: ${toTextEditingController.value.text}',
                      textDirection: dir_, style: pw.TextStyle(font: fontBase)),
                ],
              ),
              pw.SizedBox(height: 6),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('${'deposits'.tr}: \$ ${Functions.moneyFormat(getTotalDeposits().toStringAsFixed(2))}',
                      textDirection: dir_, style: pw.TextStyle(font: fontBold)),
                  pw.Text('${'withdraws'.tr}: \$ ${Functions.moneyFormat(getTotalWithdraws().toStringAsFixed(2))}',
                      textDirection: dir_, style: pw.TextStyle(font: fontBold)),
                ],
              ),
              pw.SizedBox(height: 6),
               pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text('${'current_value'.tr}: ${Functions.getCurrency(homeController.getUser())}${Functions.moneyFormat(double.parse(homeController.getUser()!.currentValue!) != 0 ? homeController.getUser()!.currentValue! : homeController.getUser()!.balance!)}',
                      textDirection: dir_, style: pw.TextStyle(font: fontBold,color: pdfColorFromFlutter(mainColor),fontSize: 20)),
                  
                ],
              ),
                ]
              )
            ],
          ),
        );
      }

      // Build PDF
      pdf.addPage(
        pw.MultiPage(
          pageTheme: pageTheme(),
          maxPages: 200,
          header: (ctx) =>
              pw.Directionality(textDirection: dir_, child: header()),
          footer: (ctx) =>
              pw.Directionality(textDirection: dir_, child: footer(ctx)),
          build: (ctx) => [
            pw.Directionality(textDirection: dir_, child: userInfo()),
            pw.Directionality(textDirection: dir_, child: kpiBand()),
            pw.Directionality(textDirection: dir_, child: dataTable()),
            pw.SizedBox(height: 12),
            pw.Directionality(textDirection: dir_, child: summaryCard()),
          ],
        ),
      );

      // Save + open
      final bytes = await pdf.save();
      final dir = await _getSafeSaveDir();
      final fileName =
          'report_${DateTime.now().toIso8601String().replaceAll(":", "-")}.pdf';
      final filePath = p.join(dir.path, fileName);
      await File(filePath).writeAsBytes(bytes, flush: true);

      await OpenFilex.open(filePath);
      SnackBarWidgetAwesome(
          'report_created'.tr, 'pdf_saved_successfully'.tr);
    } catch (e) {
      print(e);
      SnackBarWidgetAwesomeError(
        'report_generation_error'.tr,
        'unexpected_error'.tr,
      );
    } finally {
      setIsLoading(false);
    }
  }

  String _fmtDate(DateTime dt, bool isAr) {
    // localized date/time
    final df = intl.DateFormat('yyyy-MM-dd  HH:mm', isAr ? 'ar' : 'en');
    return df.format(dt);
  }

  
  // Future<void> exportReportPdf() async {
  //   setIsLoading(true);
  //   try {
  //     final font =
  //         await rootBundle.load("assets/fonts/Tajawal/Tajawal-Regular.ttf");
  //     final arabicFont = pw.Font.ttf(font);

  //     final pdf = pw.Document();

  //     final reportList = getReportList(); // Should return a List

  //     if (reportList.isEmpty) {
  //       SnackBarWidgetAwesomeError("error".tr, "no_reports_found".tr);
  //       setIsLoading(false);
  //       return;
  //     }

  //     pdf.addPage(
  //       pw.MultiPage(
  //         pageFormat: PdfPageFormat.a4,
  //         build: (pw.Context ctx) {
  //           return reportList.map((e) {
  //             return pw.Directionality(
  //               textDirection: pw.TextDirection.rtl,
  //               child: pw.Container(
  //                 margin: const pw.EdgeInsets.symmetric(vertical: 8),
  //                 decoration: pw.BoxDecoration(
  //                   borderRadius: pw.BorderRadius.circular(12),
  //                   color: PdfColors.grey300,
  //                 ),
  //                 padding: const pw.EdgeInsets.all(12),
  //                 child: pw.Column(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   children: [
  //                     pw.Row(
  //                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                       children: [
  //                         pw.Text(
  //                           e.notes ?? "",
  //                           style: pw.TextStyle(
  //                               font: arabicFont,
  //                               fontSize: 14,
  //                               fontWeight: pw.FontWeight.bold),
  //                         ),
  //                         pw.Text(
  //                           '${e.returnPercent?.toStringAsFixed(2) ?? '0.00'}%',
  //                           style: pw.TextStyle(
  //                               font: arabicFont, color: PdfColors.green),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.SizedBox(height: 4),
  //                     pw.Text('من: ${e.from}',
  //                         style: pw.TextStyle(font: arabicFont)),
  //                     pw.Text('إلى: ${e.to}',
  //                         style: pw.TextStyle(font: arabicFont)),
  //                     pw.Text(
  //                         'القيمة: ${e.returnValue} - المجموع: ${e.balance}',
  //                         style: pw.TextStyle(font: arabicFont)),
  //                   ],
  //                 ),
  //               ),
  //             );
  //           }).toList();
  //         },
  //       ),
  //     );

  //     final output = await getExternalStorageDirectory();
  //     final filePath =
  //         '${output!.path}/report_${DateTime.now().millisecondsSinceEpoch}.pdf';
  //     final file = File(filePath);
  //     await file.writeAsBytes(await pdf.save());

  //     SnackBarWidgetAwesome(
  //         'Report Created'.tr, 'PDF file saved successfully'.tr);
  //     // await OpenFile.open(filePath);
  //   } catch (e) {
  //     SnackBarWidgetAwesomeError('Report Generation Error'.tr,
  //         'An unexpected error occurred. Please try again.'.tr);
  //   } finally {
  //     setIsLoading(false);
  //   }
  // }

  void validateFromDate() {
    String value = fromTextEditingController.value.text;
    if (value.isEmpty) {
      fromDateError.value = 'required_field'.trParams({
        'name': 'start_date'.trParams({
          'date': '',
        }),
      });
    } else {
      fromDateError.value = '';
    }
  }

  void validateToDate() {
    String fromDate = fromTextEditingController.value.text;
    String toDate = toTextEditingController.value.text;

    if (toDate.isEmpty) {
      toDateError.value = 'required_field'.trParams({
        'name': 'start_date'.trParams({
          'date': '',
        }),
      });
    } else {
      DateTime from = DateTime.tryParse(fromDate) ?? DateTime.now();
      DateTime to = DateTime.tryParse(toDate) ?? DateTime.now();

      if (!to.isAfter(from)) {
        toDateError.value = 'required_field'.trParams({
          'name': 'end_date'.trParams({
            'date': '',
          }),
        });
        ;
      } else {
        toDateError.value = '';
      }
    }
  }

  bool validateForm() {
    validateFromDate();
    validateToDate();

    return fromDateError.value.isEmpty && toDateError.value.isEmpty;
  }

  void onSearchButtonClick() {
    if (validateForm()) {
      sendReport();
    }
  }

  Color getTextColor(double value) {
    if (value == 0) {
      return Colors.grey;
    }

    return getIfInvestmentPositive() ? activeTextColor : secondaryColor;
  }

  String getDate(String value) {
    return intl.DateFormat(Get.locale?.languageCode.compareTo('ar') == 0
            ? 'yyyy/MM/dd'
            : 'dd/MM/yyyy')
        .format(tz.TZDateTime.parse(
            kuwaitTimezoneLocation, value.replaceAll('/', '-') + ' 00:00:00'))
        .toString();
  }

  Widget getIcon(double value) {
    return value == 0
        ? Iconify(
            Get.locale?.languageCode.compareTo('ar') == 0
                ? Bi.arrow_left_short
                : Bi.arrow_right_short,
            size: 16.h,
            color: getAmountColor(value),
          )
        : Iconify(
            value >= 0 ? Bi.arrow_up_short : Bi.arrow_down_short,
            size: 16.h,
            color: getAmountColor(value),
          );
  }

  Color getAmountColor(double value) {
    if (value == 0) {
      return greyReportText;
    }

    return value > 0 ? activeTextColor : inActiveReportText;
  }

  String getInitialDateText(value) {
    if (Get.locale?.languageCode.compareTo('ar') == 0) {
      return Functions.reverseText(value);
    }
    return value;
  }

  void sendReport() {
    setIsLoading(true);
    final FormData _formData = FormData({
      'start_date': getFromTextEditingController().text,
      'end_date': getToTextEditingController().text,
    });

    reportProvider.getReport(_formData).then((value) {
      print("reporepo" + value.body.toString());

      setIsLoading(false);
      if (value.statusCode == 200) {
        setTotalDeposits((value.body['data']['deposit_sum'] as num).toDouble());
        setTotalWithdraws(
            (value.body['data']['withdraw_sum'] as num).toDouble());
        // setStartInvestment(
        //     (value.body['data']['start_investment'] as num).toDouble());

        setStartInvestment(
            (value.body['data']['start_investment'] as num).toDouble());
        // setEndInvestment(
        //     (value.body['data']['end_investment'] as num).toDouble());

        double end_investment =
            (value.body['data']['end_investment'] as num).toDouble();
        if (end_investment == 0) {
          setEndInvestment(
              double.parse(homeController.getUser()!.currentValue!));
        } else {
          setEndInvestment(
              (value.body['data']['end_investment'] as num).toDouble());
        }

        if (tz.TZDateTime.now(kuwaitTimezoneLocation).isSameDay(
            tz.TZDateTime.parse(
                kuwaitTimezoneLocation, value.body['data']['used_end_date']))) {
          print('same day');
          setEndInvestment(
              double.parse(homeController.getUser()?.currentValue ?? '0'));
        }

        if (value.body['data']['deposit_date'] != null) {
          setStartDate(intl.DateFormat('yyyy/MM/dd').format(tz.TZDateTime.parse(
              kuwaitTimezoneLocation,
              value.body['data']['deposit_date'] as String)));
        } else {
          setStartDate(getFromTextEditingController().text);
        }

        setEndDate(getToTextEditingController().text);

        setInvestmentDifference(getEndInvestment() - getStartInvestment());
        if (getStartInvestment() == 0) {
          setInvestmentPercent(0.0);
        } else {
          setInvestmentPercent(((getEndInvestment() - getStartInvestment()) /
                  getStartInvestment()) *
              100);
        }
        fromTextEditingController.value.text =
            value.body['data']['used_start_date'] ?? "";

        if (fromTextEditingController.value.text == "") {
          toTextEditingController.value.text = "";
        } else {
          toTextEditingController.value.text = value.body['data']
                  ['used_end_date'] ??
              fromTextEditingController.value.text;
        }

        // intl.DateFormat('yyyy-MM-dd').format(DateTime.now());
        update();
      }
    });
    update();
  }

  void getReports() {
    setIsLoading(true);
    reportProvider.getReports().then((value) {
      setIsLoading(false);
      if (value.statusCode == 200) {
        final reports = InvestmentReportList.fromJson(value.body);
        setReportList(reports.data);
      }
    });
  }

  void scrollToItem() {
    scrollController.animateTo(
      690.h, // Adjust this value to match the position of the item you want to scroll to
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onInit() {
    getReports();
    sendReport();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
