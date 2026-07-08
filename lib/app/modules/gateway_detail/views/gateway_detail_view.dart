import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as dom;

import '../controllers/gateway_detail_controller.dart';

class GatewayDetailView extends GetView<GatewayDetailController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      body: Obx(
        () => Stack(
          // mainAxisSize: MainAxisSize.min,
          children: [
            ListView(
              shrinkWrap: true,
              children: [
                SizedBox(
                  height: 60,
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20.h, horizontal: 5.w),
                  child: controller.getIsLoading()
                      ? Center(
                          child: LoadingLogoWidget(
                          width: 60,
                        ))
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 60.h),
                            Text(
                              '${'instructions'.tr}:',
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: ThemeController.to.getIsDarkMode
                                    ? containerColorDarkTheme
                                    : containerColorLightTheme,
                              ),
                              child: SelectionArea(
                                // child: HtmlWidget(
                                //   controller.getData(),
                                //   factoryBuilder: () => MyHtmlWidgetFactory(),
                                //   onTapUrl: (url) async {
                                //     if (await canLaunchUrl(Uri.parse(url))) {
                                //       return await launchUrl(Uri.parse(url));
                                //     } else {
                                //       return false;
                                //       // throw 'Could not launch $url';
                                //     }
                                //   },
                                // ),
                                child: HtmlWithNativeTable(
                                  html: controller.getData(),
                                  factory: MyHtmlWidgetFactory(),
                                ),
                              ),
                            ),
                            SizedBox(height: 15.h),
                          ],
                        ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.center,
              child: controller.getIsLoading()
                  ? Center(
                      child: LoadingLogoWidget(
                      width: 60,
                    ))
                  : SizedBox.shrink(),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: 150.h,
                decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? mainColorDarkTheme
                        : mainColor,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(25.r))),
                child: PageHeaderWidget(
                  title: 'gateway'.tr,
                  canBack: true,
                  hasNotificationIcon: false,
                  icon: const SizedBox(),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: EdgeInsets.only(right: 17.w, left: 16.w, bottom: 60.h),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    // primary: mainColor,
                    backgroundColor: ThemeController.to.getIsDarkMode
                        ? mainColorDarkTheme
                        : mainColor,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'close'.tr,
                        style: TextStyle(
                          //fontFamily: FontFamily.inter,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}

class MyHtmlWidgetFactory extends WidgetFactory {
  @override
  Widget buildGestureDetector_(
    BuildMetadata meta,
    Widget child,
    GestureTapCallback onTap,
  ) {
    return GestureDetector(
      child: child,
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
    );
  }

  @override
  Future<bool> onTapUrl(String url) {
    if (url.toLowerCase().endsWith('.pdf')) {
      // Download the PDF file using flutter_downloader

      Functions.downloadFile(url, isPdf: true);
      return Future.value(true);
    } else {
      // Launch the URL in the default web browser
      return launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
class ParsedTable {
  final List<String> headers;          // always length == columnCount
  final List<List<String>> rows;       // each row length == columnCount
  final int columnCount;
  const ParsedTable({
    required this.headers,
    required this.rows,
    required this.columnCount,
  });
}

ParsedTable _parseHtmlTable(String tableHtml) {
  final frag = html_parser.parseFragment(tableHtml);
  final table = frag.querySelector('table');
  if (table == null) {
    return const ParsedTable(headers: [], rows: [], columnCount: 0);
  }

  // ---- headers
  final headers = <String>[];
  final thead = table.querySelector('thead');
  final headerRow = thead?.querySelector('tr') ?? table.querySelector('tr');
  if (headerRow != null) {
    for (final th in headerRow.querySelectorAll('th')) {
      headers.add(th.text.trim());
    }
  }

  // ---- rows
  final body = table.querySelector('tbody') ?? table;
  final trs = body.querySelectorAll('tr');
  final rawRows = <List<String>>[];
  for (final tr in trs) {
    // skip the headerRow if it’s part of <table> directly and we already took th’s
    if (tr == headerRow && headers.isNotEmpty) continue;

    final tds = tr.querySelectorAll('td');
    if (tds.isEmpty) continue;

    rawRows.add(tds.map((td) => td.text.trim()).toList());
  }

  // ---- decide column count
  int columnCount = 0;
  if (headers.isNotEmpty) {
    columnCount = headers.length;
  } else if (rawRows.isNotEmpty) {
    columnCount = rawRows.map((r) => r.length).fold<int>(0, (m, l) => l > m ? l : m);
  }

  if (columnCount == 0) {
    return const ParsedTable(headers: [], rows: [], columnCount: 0);
  }

  // ---- ensure headers exist and match columnCount
  final normalizedHeaders = headers.isNotEmpty
      ? List<String>.from(headers)
      : List<String>.generate(columnCount, (i) => '');

  if (normalizedHeaders.length != columnCount) {
    // pad or trim just in case
    if (normalizedHeaders.length < columnCount) {
      normalizedHeaders.addAll(List.filled(columnCount - normalizedHeaders.length, ''));
    } else {
      normalizedHeaders.removeRange(columnCount, normalizedHeaders.length);
    }
  }

  // ---- normalize rows to columnCount (pad with '')
  final normalizedRows = rawRows.map((r) {
    if (r.length == columnCount) return r;
    if (r.length < columnCount) {
      return [...r, ...List.filled(columnCount - r.length, '')];
    }
    return r.sublist(0, columnCount);
  }).toList();

  return ParsedTable(
    headers: normalizedHeaders,
    rows: normalizedRows,
    columnCount: columnCount,
  );
}

class HtmlWithNativeTable extends StatelessWidget {
  final String html;
  final WidgetFactory factory;

  const HtmlWithNativeTable({
    super.key,
    required this.html,
    required this.factory,
  });

  @override
  Widget build(BuildContext context) {
    final reg = RegExp(r'<table[\s\S]*?<\/table>', caseSensitive: false);
    final match = reg.firstMatch(html);

    // No table? render normally.
    if (match == null) {
      return HtmlWidget(html, factoryBuilder: () => factory);
    }

    final before = html.substring(0, match.start);
    final tableHtml = html.substring(match.start, match.end);
    final after = html.substring(match.end);

    final parsed = _parseHtmlTable(tableHtml);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (before.trim().isNotEmpty)
          HtmlWidget(before, factoryBuilder: () => factory),

        // The table area
        if (parsed.rows.isNotEmpty || parsed.headers.isNotEmpty)
          Directionality(
            // RTL support for Arabic
            textDirection: TextDirection.rtl,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: MediaQuery.of(context).size.width,
                ),
                child:  (parsed.rows.isNotEmpty || parsed.headers.isNotEmpty)?
  _buildTable(parsed, context):SizedBox(),
              ),
            ),
          ),

        if (after.trim().isNotEmpty)
          HtmlWidget(after, factoryBuilder: () => factory),
      ],
    );
  }
  Widget _buildTable(ParsedTable parsed, BuildContext context) {
  // nothing to show
  if (parsed.columnCount == 0 || (parsed.headers.isEmpty && parsed.rows.isEmpty)) {
    return const SizedBox.shrink();
  }

  // build columns
  final columns = parsed.headers
      .map((h) => DataColumn(
            label: Text(
              h,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ))
      .toList();

  // build rows (guaranteed balanced)
  final rows = parsed.rows
      .map(
        (r) => DataRow(
          cells: List.generate(
            parsed.columnCount,
            (i) => DataCell(
              SizedBox(
                width: 140, // adjust per your design
                child: Text(
                  r[i],
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      )
      .toList();

  return Directionality(
    textDirection: TextDirection.rtl,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width),
        child: DataTable(
           border: TableBorder.all(   // 👈 add this
          color: Colors.grey.shade400,
          width: 1,
        ),
          columns: columns,
          rows: rows,
          headingRowHeight: 44,
          dataRowMinHeight: 44,
        ),
      ),
    ),
  );
}

}
