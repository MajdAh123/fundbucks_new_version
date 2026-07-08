// import 'package:fundbucks/app/modules/theme_controller.dart';
// import 'package:fundbucks/app/utils/utils.dart';
// import 'package:fundbucks/app/widgets/logoAnimation.dart';
// import 'package:fundbucks/app/widgets/widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'package:get/get.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// import '../controllers/webview_controller.dart';

// class WebviewView extends GetView<WebviewController> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ThemeController.to.getIsDarkMode
//           ? backgroundColorDarkTheme
//           : backgroundColorLightTheme,
//       body: Obx(
//         () => Column(
          
//           children: [
            
//             Container(
//               height: 150.h,
//               decoration: BoxDecoration(
//                 borderRadius:
//                     BorderRadius.vertical(bottom: Radius.circular(30)),
//                 color: ThemeController.to.getIsDarkMode
//                     ? mainColorDarkTheme
//                     : mainColor,
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   SizedBox(
//                     width: 70.w,
//                     child: IconButton(onPressed: (){
//                       Get.back();
//                     }, icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,))),
//                   Container(
//                     width: 70.w,
//                     height: 70.w,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(30.r),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black26,
//                                   blurRadius: 10,
//                                   spreadRadius: 1,
//                                   offset: Offset(0, 1),
//                                 ),
//                               ],
//                               image: DecorationImage(image: AssetImage('assets/images/png/logo.png',))
//                             ),
//                             // padding: EdgeInsets.all(2.r),
//                             // child: CircleAvatar(
//                             //   radius: 28.r,
//                             //   backgroundColor: Colors.red,
//                             //   backgroundImage: AssetImage(
//                             //     'assets/images/png/logo.png',
                                
//                             //     // ),
//                             //   ),
//                             // ),
//                           ),
//                           SizedBox(width: 70.w,)
//                 ],
//               )
//               //  PageHeaderWidget(
//               //   title: controller.getPageTitle(),
//               //   canBack: true,
//               //   hasNotificationIcon: false,
//               //   icon: const SizedBox(),
//               // ),
//             ),
//             Expanded(
//               child: Container(
//                 margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
//                 child: controller.getIsLoading() ||
//                         controller.checkIfPageIsLoading()
//                     ? Center(
//                         child: LoadingLogoWidget(
//                         width: 60,
//                       ))
//                     : WebViewWidget(controller: controller.webviewController),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';

import '../controllers/webview_controller.dart';

class WebviewView extends GetView<WebviewController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme
          : backgroundColorLightTheme,
      body: Obx(() {
        final loading = controller.isLoading.value;
        final mode = controller.mode.value;

        return Column(
          children: [
            // Header
            Container(
              height: 150.h,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(30)),
                color: ThemeController.to.getIsDarkMode
                    ? mainColorDarkTheme
                    : mainColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 70.w,
                    child: IconButton(
                      onPressed: Get.back,
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                    ),
                  ),
                  Container(
                    width: 70.w,
                    height: 70.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          spreadRadius: 1,
                          offset: Offset(0, 1),
                        ),
                      ],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/png/logo.png'),
                      ),
                    ),
                  ),
                  SizedBox(width: 70.w),
                ],
              ),
            ),

            // Body
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
                child: loading
                    ? Center(child: LoadingLogoWidget(width: 60))
                    : (mode == WebDocMode.pdfSinglePage)
                        ? _PdfSinglePage()
                        :(mode == WebDocMode.pdfFull)?PdfViewPinch(
          controller: controller.pdfController!,
          onDocumentError: (e) => debugPrint('PDF doc error: $e'),
          
          // onError: (e) => debugPrint('PDF view error: $e'),
        ): WebViewWidget(
                            key: ValueKey(controller.pageWebUrl.value),
                            controller: controller.webviewController,
                          ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _PdfSinglePage extends GetView<WebviewController> {
  @override
  Widget build(BuildContext context) {
    final bytes = controller.pdfFirstPageBytes;
    if (bytes == null || bytes.isEmpty) {
      return const Center(child: Text('Unable to render preview.'));
    }
    // Show just page 1 as an image
    return Center(
      child: InteractiveViewer(
         panEnabled: true,
        minScale: 0.8,
        maxScale: 4.0,
        boundaryMargin: EdgeInsets.all(20),
        child: Image.memory(bytes, fit: BoxFit.contain, width: double.infinity),
      ),
    );
  }
}
