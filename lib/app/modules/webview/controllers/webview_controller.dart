// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'package:fundbucks/app/modules/webview/providers/webview_provider.dart';
// import 'package:webview_flutter/webview_flutter.dart' as webview;

// class WebviewController extends GetxController {
//   final WebviewProvider webviewProvider;
//   WebviewController({
//     required this.webviewProvider,
//   });

//   webview.WebViewController webviewController = webview.WebViewController();

//   var pageTitle = ''.obs;
//   var pageWebUrl = ''.obs;
//   var id = 0.obs;

//   var isLoading = false.obs;

//   void setPageTitle(String pageTitle) => this.pageTitle.value = pageTitle;
//   String getPageTitle() => pageTitle.value;

//   void setId(int id) => this.id.value = id;
//   int getId() => id.value;

//   void setIsLoading(bool isLoading) => this.isLoading.value = isLoading;
//   bool getIsLoading() => isLoading.value;

//   void setPageWebUrl(String pageWebUrl) => this.pageWebUrl.value = pageWebUrl;
//   String getPageWebUrl() => pageWebUrl.value;

//   bool checkIfPageIsLoading() => getPageWebUrl().isEmpty;

//   @override
//   void onInit() {
//     getPageParameter();
//     initWebView();

//     super.onInit();
//   }

//   void getPageParameter() {
//     var data = Get.arguments;
//     setPageTitle(data[0]);
//     setId(data[1]);
//   }

//   void initWebView() {
//     setIsLoading(true);
//     webviewProvider.getWebViewUrlType(getId()).then((value) {
//       print(value.body);
//       if (value.statusCode == 200) {
//         setPageWebUrl(value.body['data']);
//         webviewController = webview.WebViewController()
//           ..setJavaScriptMode(webview.JavaScriptMode.unrestricted)
//           ..setBackgroundColor(Colors.white)
//           ..setNavigationDelegate(
//             webview.NavigationDelegate(
//               onProgress: (int progress) {
//                 // Update loading bar.
//               },
//               onPageStarted: (String url) {},
//               onPageFinished: (String url) {},
//               onWebResourceError: (webview.WebResourceError error) {},
//               onNavigationRequest: (webview.NavigationRequest request) {
//                 // if (request.url.startsWith('https://www.youtube.com/')) {
//                 //   return webview.NavigationDecision.prevent;
//                 // }
//                 return webview.NavigationDecision.navigate;
//               },
//             ),
//           )
//           ..loadRequest(Uri.parse(getPageWebUrl()));
//         setIsLoading(false);
//       }
//     });
//   }

//   @override
//   void onReady() {
//     super.onReady();
//   }

//   @override
//   void onClose() {}
// }
import 'dart:io' show Platform;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:webview_flutter/webview_flutter.dart' as webview;
import 'package:webview_flutter_android/webview_flutter_android.dart' as wva;
import 'package:pdfx/pdfx.dart';
import 'package:html/parser.dart' as html_parser;

import 'package:fundbucks/app/modules/webview/providers/webview_provider.dart';

enum WebDocMode { web, pdfSinglePage, pdfFull } // <— add pdfFull

class WebviewController extends GetxController {
  final WebviewProvider webviewProvider;
  WebviewController({required this.webviewProvider});

  // args/state
  final pageTitle = ''.obs;
  final id = 0.obs;

  final isLoading = false.obs;
  final pageWebUrl = ''.obs;
  final mode = WebDocMode.web.obs;

  // webview
  webview.WebViewController webviewController = webview.WebViewController();

  // single-page PDF preview (legacy)
  Uint8List? pdfFirstPageBytes;

  // FULL PDF viewer controller
  PdfControllerPinch? pdfController; // <— add this

  @override
  void onInit() {
    _readArgs();
    _loadEntry();
    super.onInit();
  }

  @override
  void onClose() {
    pdfController?.dispose(); // <— dispose controller
    super.onClose();
  }

  void _readArgs() {
    final data = Get.arguments;
    if (data is List && data.length >= 2) {
      pageTitle.value = (data[0] ?? '').toString();
      id.value = data[1] ?? 0;
    }
  }

  bool _looksPdf(String url) => url.toLowerCase().endsWith('.pdf');

  Uri? _resolve(Uri base, String? href) {
    if (href == null || href.isEmpty) return null;
    final u = Uri.parse(href);
    return u.hasScheme ? u : base.resolveUri(u);
  }

  Uri? _extractPdfUrl(String html, Uri base) {
    final doc = html_parser.parse(html);

    for (final a in doc.querySelectorAll('a[href]')) {
      final u = _resolve(base, a.attributes['href']);
      if (u != null && _looksPdf(u.toString())) return u;
    }
    for (final el in doc.querySelectorAll('iframe[src], embed[src]')) {
      final u = _resolve(base, el.attributes['src']);
      if (u == null) continue;
      if (_looksPdf(u.toString())) return u;
      final qp = u.queryParameters;
      final inner = qp['url'] ?? qp['file'];
      final innerUri = _resolve(base, inner);
      if (innerUri != null && _looksPdf(innerUri.toString())) return innerUri;
    }
    return null;
  }

  String _wrapPdfForAndroid(String pdfUrl) =>
      'https://docs.google.com/gview?embedded=true&url=${Uri.encodeComponent(pdfUrl)}';

  Future<void> _loadEntry() async {
    isLoading.value = true;

    final resp = await webviewProvider.getWebViewUrlType(id.value);
    if (resp.statusCode != 200) {
      isLoading.value = false;
      return;
    }

    final apiUrl = (resp.body['data'] ?? '').toString().trim();
    if (apiUrl.isEmpty) {
      isLoading.value = false;
      return;
    }

    // Case 1: direct PDF
    if (_looksPdf(apiUrl)) {
      await _handlePdfUrl(apiUrl);
      isLoading.value = false;
      return;
    }

    // Case 2: HTML page -> try to find an embedded PDF
    try {
      final base = Uri.parse(apiUrl);
      final r = await http.get(
        base,
        headers: {
          'User-Agent':
              'Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 '
              '(KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1',
          'Accept':
              'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
        },
      );

      if (r.statusCode == 200) {
        final pdf = _extractPdfUrl(r.body, base);
        if (pdf != null) {
          await _handlePdfUrl(pdf.toString());
          isLoading.value = false;
          return;
        }
      }
    } catch (_) {
      // fall through
    }

    // Fallback: just load the page in WebView
    mode.value = WebDocMode.web;
    pageWebUrl.value = apiUrl;
    await _initWebView(apiUrl);
    isLoading.value = false;
  }

  // === NEW: show the full PDF using pdfx viewer ===
  Future<void> _handlePdfUrl(String pdfUrl) async {
    isLoading.value = true;
    try {
      // Download PDF bytes (you can switch to saving to a temp file if files are large)
      final r = await http.get(Uri.parse(pdfUrl));
      if (r.statusCode != 200) {
        // fallback: show via web if download fails
        mode.value = WebDocMode.web;
        final wrapped = _wrapPdfForAndroid(pdfUrl);
        pageWebUrl.value = wrapped;
        await _initWebView(wrapped);
        return;
      }

      // Build a PdfDocument and controller
      Future<PdfDocument> doc =  PdfDocument.openData(r.bodyBytes);
      pdfController?.dispose();
      pdfController = PdfControllerPinch(document: doc);

      // Switch UI to full PDF mode
      mode.value = WebDocMode.pdfFull;
    } catch (e) {
      debugPrint('PDF load failed: $e');
      // fallback to web
      mode.value = WebDocMode.web;
      final wrapped = _wrapPdfForAndroid(pdfUrl);
      pageWebUrl.value = wrapped;
      await _initWebView(wrapped);
    } finally {
      isLoading.value = false;
    }
  }

  // (keep this if you still want the single-page preview in some flows)
  Future<void> _renderPdfFirstPage(String url) async {
    pdfFirstPageBytes = null;
    try {
      final r = await http.get(Uri.parse(url));
      if (r.statusCode != 200) return;

      final doc = await PdfDocument.openData(r.bodyBytes);
      final page = await doc.getPage(1);
      final img = await page.render(
        width: page.width,
        height: page.height,
        format: PdfPageImageFormat.png,
      );
      await page.close();
      await doc.close();
      if (img != null) pdfFirstPageBytes = img.bytes;
    } catch (e) {
      debugPrint('PDF first-page render failed: $e');
    }
  }

  Future<void> _initWebView(String url) async {
    final params = const webview.PlatformWebViewControllerCreationParams();
    final ctrl = webview.WebViewController.fromPlatformCreationParams(params);

    if (ctrl.platform is wva.AndroidWebViewController) {
      final a = ctrl.platform as wva.AndroidWebViewController;
      await wva.AndroidWebViewController.enableDebugging(true);
      await a.setMediaPlaybackRequiresUserGesture(false);
      try { await a.setMixedContentMode(wva.MixedContentMode.alwaysAllow); } catch (_) {}
    }

    await ctrl.setJavaScriptMode(webview.JavaScriptMode.unrestricted);
    await ctrl.setBackgroundColor(Colors.white);
    await ctrl.setNavigationDelegate(
      webview.NavigationDelegate(
        onPageStarted: (_) => isLoading.value = true,
        onPageFinished: (_) => isLoading.value = false,
        onWebResourceError: (e) {
          debugPrint('WEBVIEW ERROR: ${e.errorCode} ${e.description}');
          isLoading.value = false;
        },
        onNavigationRequest: (r) {
          final u = r.url;
          if (_looksPdf(u)) {
            _handlePdfUrl(u);
            return webview.NavigationDecision.prevent;
          }
          if (r.isMainFrame == false) {
            ctrl.loadRequest(Uri.parse(u));
            return webview.NavigationDecision.prevent;
          }
          return webview.NavigationDecision.navigate;
        },
      ),
    );

    await ctrl.loadRequest(Uri.parse(url));
    webviewController = ctrl;
  }
}