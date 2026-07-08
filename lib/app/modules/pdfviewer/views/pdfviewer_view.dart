import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';

import '../controllers/pdfviewer_controller.dart';

class PdfviewerView extends GetView<PdfviewerController> {
  const PdfviewerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      floatingActionButton: FloatingActionButton(
        onPressed: controller.downloadPdf,
        backgroundColor:
            ThemeController.to.getIsDarkMode ? mainColorDarkTheme : mainColor,
        child: const Icon(Icons.download),
      ),
      body: Obx(
        () => Column(
          children: [
            Container(
              height: 90.h,
              color: ThemeController.to.getIsDarkMode
                  ? mainColorDarkTheme
                  : mainColor,
              child: const PageHeaderWidget(
                title: 'download_bank_details', // uses .tr inside widget
                canBack: true,
                hasNotificationIcon: false,
                icon: SizedBox(),
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(
                  left: 17.w,
                  right: 16.w,
                  top: 20.h,
                  bottom: 15.h,
                ),
                child: _buildPdfArea(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPdfArea() {
    final isLoading = controller.getIsLoading();
    final hasUrl = controller.getPdfUrlVar().isNotEmpty;
    final pdfCtrl = controller.pdfController.value;

    if (isLoading || !hasUrl) {
      return const Center(child: LoadingLogoWidget(width: 60));
    }

    if (pdfCtrl == null) {
      // If something failed while loading
      return const Center(child: Text('Unable to load PDF'));
    }

    return PdfView(
      controller: pdfCtrl,
      // optional niceties:
      physics: const BouncingScrollPhysics(),
      builders: PdfViewBuilders<DefaultBuilderOptions>(
        options: const DefaultBuilderOptions(),
        documentLoaderBuilder: (_) =>
            const Center(child: LoadingLogoWidget(width: 60)),
        pageLoaderBuilder: (_) =>
            const Center(child: CircularProgressIndicator()),
        errorBuilder: (_, error) => Center(
          child: Text('PDF error: $error'),
        ),
      ),
    );
  }
}
