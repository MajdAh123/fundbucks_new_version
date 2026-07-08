// pubspec.yaml:
// dependencies:
//   pdfx: ^2.6.0
//   http: ^1.2.2   // or your existing http client

import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pdfx/pdfx.dart';

import 'package:fundbucks/app/modules/pdfviewer/providers/pdfviewer_provider.dart';
import 'package:fundbucks/app/utils/utils.dart';

class PdfviewerController extends GetxController {
  // ---- state ----
  final isLoading = false.obs;
  final pdfUrl = ''.obs;

  /// pdfx controller (nullable until loaded)
  final Rx<PdfController?> pdfController = Rx<PdfController?>(null);

  // optional: expose current document if you need it for anything else
  final Rx<PdfDocument?> pdfDocument = Rx<PdfDocument?>(null);

  // ---- DI ----
  final PdfviewerProvider pdfviewerProvider;

  PdfviewerController({required this.pdfviewerProvider});

  // ---- getters/setters (if you still use them elsewhere) ----
  void setIsLoading(bool v) => isLoading.value = v;
  bool getIsLoading() => isLoading.value;

  void setPdfUrlVar(String v) => pdfUrl.value = v;
  String getPdfUrlVar() => pdfUrl.value;

  void setPdfDocument(PdfDocument d) => pdfDocument.value = d;
  PdfDocument? getPdfDocument() => pdfDocument.value;

  // ---- lifecycle ----
  @override
  void onInit() {
    super.onInit();
    _getPdfUrlAndLoad();
  }

  @override
  void onClose() {
    // Dispose pdfx controller to free native resources
    pdfController.value?.dispose();
    super.onClose();
  }

  // ---- actions ----
  Future<void> _getPdfUrlAndLoad() async {
    setIsLoading(true);
    try {
      final resp = await pdfviewerProvider.getPdfUrl();
      // debug
      // print(resp.body);

      if (resp.statusCode == 200 && resp.body['data'] != null) {
        final url = resp.body['data'].toString().trim();
        setPdfUrlVar(url);
        await _loadPdfFromNetwork(url);
      } else {
        Get.snackbar('PDF', 'Failed to get PDF URL (${resp.statusCode})');
      }
    } catch (e) {
      Get.snackbar('PDF', 'Error: $e');
    } finally {
      setIsLoading(false);
    }
  }

  Future<void> _loadPdfFromNetwork(String url) async {
  setIsLoading(true);
  try {
    final uri = Uri.parse(url);
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw 'HTTP ${res.statusCode} while downloading PDF';
    }

    final bytes = res.bodyBytes;

    // pdfx (your version) wants a Future<PdfDocument> here:
    final futureDoc = PdfDocument.openData(bytes);

    // Dispose old controller and set a new one with the FUTURE
    pdfController.value?.dispose();
    pdfController.value = PdfController(document: futureDoc);

    // If you also keep the resolved document in state:
    final doc = await futureDoc;      // resolves Future<PdfDocument>
    setPdfDocument(doc);              // optional, if you use it elsewhere
  } catch (e) {
    Get.snackbar('PDF', 'Load error: $e');
  } finally {
    setIsLoading(false);
  }
}



  Future<void> reload() async {
    final url = getPdfUrlVar();
    if (url.isNotEmpty) {
      await _loadPdfFromNetwork(url);
    } else {
      await _getPdfUrlAndLoad();
    }
  }

  Future<void> downloadPdf() async {
    await Functions.downloadFile(getPdfUrlVar(), isPdf: true);
  }
}
