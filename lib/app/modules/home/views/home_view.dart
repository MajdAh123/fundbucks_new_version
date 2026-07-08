import 'dart:io';

import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/logoAnimation.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter_android/webview_flutter_android.dart';
// import 'package:webview_flutter_android/webview_flutter_android.dart';

import 'package:custom_rating_bar/custom_rating_bar.dart';

import '../controllers/home_controller.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';


class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // controller.navigatePage(controller.getIndex());
      final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
      return Stack(
        children: [
          WillPopScope(
            onWillPop: () async {
              if (controller.getIndex() == 3) {
                if (Get.find<OperationController>().getCurrentIndex() != 0) {
                  Get.find<OperationController>().setCurrentIndex(0);
                  return false;
                }
              }
              return true;
            },
            child: Scaffold(
              extendBody: true,
              
                // resizeToAvoidBottomInset: false,
                bottomNavigationBar: Container(
                  // color: mainColor,
                  child: SafeArea(
                    top: false,
                    minimum: EdgeInsets.zero,
                     child: StretchedBottomNavigationBar()),
                ),
                backgroundColor: ThemeController.to.getIsDarkMode
                    ? backgroundColorDarkTheme
                    : backgroundColorLightTheme,
                body: NotificationListener<ScrollNotification>(
                  onNotification: controller.handleScroll,
                  child: Obx(
                    () => controller.getIsLoading()
                        ? Center(child: LoadingLogoWidget())
                        : controller.getIsError()
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'something_happened'.tr,
                                      style: TextStyle(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    ElevatedButton.icon(
                                        onPressed: controller.getUserApi,
                                        icon: Icon(Icons.refresh_outlined),
                                        label: Text('reload'.tr)),
                                  ],
                                ),
                              )
                            : controller.getIsChangingWallter()
                                ? Center(child: LoadingLogoWidget())
                                : Stack(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(top: 0.h),
                                        child: GetBuilder<HomeController>(
                                          builder: (cont) {
                                            return PageView.builder(
                                              reverse:isAr,
                                              controller: controller.pageController,
                                              itemCount: controller.allScreens.length,
                                              itemBuilder: (context, index) {
                                                return AnimatedBuilder(
                                                  animation:
                                                      controller.pageController,
                                                  builder: (context, child) {
                                                    
                                                    double value = 1.0;
                                            
                                                    // if (controller.pageController
                                                    //     .position.haveDimensions) {
                                                    //   value = controller
                                                    //           .pageController.page! -
                                                    //       index;
                                                    //   value =
                                                    //       (1 - (value.abs() * 0.3))
                                                    //           .clamp(0.0, 1.0);
                                                    // }
                                            
                                                    // Use the opacity animation controller's value
                                                    return Transform(
                                                      transform: Matrix4.identity()
                                                        ..rotateY((1 - value) * 0.2)
                                                        ..scale(value, value),
                                                      alignment: Alignment.center,
                                                      child: Obx(() =>
                                                      
                                                      !isAr? 
                                                         controller.allScreens[
                                                              controller.getIndex()]
                                                              :controller.allScreens.reversed.toList()[
                                                              controller.getIndex()]
                                                              ),
                                                    );
                                                  },
                                                );
                                              },
                                              onPageChanged: (index) {
                                                controller.index.value = index;
                                              },
                                            );
                                          }
                                        ),
                                      ),
                                      // const ChatBotWidget(),
                                      Obx(() => !controller.isChatVisible.value
                                          ? SizedBox()
                                          : ChatBotWidget()),
                                      Obx(() => controller.getIndex()!=3?SizedBox():Get.find<OperationController>().getCurrentIndex()!=5?SizedBox(): !controller.isChatVisible.value
                                          ? Positioned(
                                              // bottom:Get.height<700? 50.h: (Get.height * .15) - 120,
                                              bottom: controller.getIndex() == 2
                                                  ? null
                                                  : Get.find<OperationController>().getCurrentIndex()==5?null: 10,
                                              top: controller.getIndex() == 2
                                                  ? 30
                                                  :Get.find<OperationController>().getCurrentIndex()==5?Platform.isIOS? 80.h:70.h: null,
                                              right:Get.find<OperationController>().getCurrentIndex()==5? Get.locale?.languageCode.compareTo('ar') == 0? 50.w:null: 10,
                                              left: Get.find<OperationController>().getCurrentIndex()==5? Get.locale?.languageCode.compareTo('ar') == 0? null:50.w: null,
                                              child: GestureDetector(
                                                  onTap: controller.toggleChat,
                                                  child: Container(
                                                    constraints: BoxConstraints(
                                                      maxWidth: 60,
                                                      maxHeight: 60,
                                                    ),
                                                    width: 50.w,
                                                    height: 50.w,
                                                    decoration: BoxDecoration(
                                                      // color: Colors.red,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                200),
                                                        boxShadow: [
                                                          BoxShadow(
                                                              color: controller
                                                                          .getIndex() ==
                                                                      2
                                                                  ? controller
                                                                      .walletColor()
                                                                      .value
                                                                      .withOpacity(
                                                                          .7)
                                                                  : ThemeController
                                                                          .to
                                                                          .getIsDarkMode
                                                                      ? mainColorDarkTheme
                                                                          .withOpacity(
                                                                              .5)
                                                                      : mainColor
                                                                          .withOpacity(
                                                                              .5),
                                                              blurRadius: 2,
                                                              offset:
                                                                  Offset(1, 1),
                                                              spreadRadius: 2)
                                                        ],
                                                        image: DecorationImage(
                                                          image: AssetImage(
                                                              "assets/images/robot.gif"),
                                                        )),
                                                  )
                                                  // Container(
                                                  //     height: 120.h,
                                                  //     width: 25.w,
                                                  //     decoration: BoxDecoration(
                                                  //         boxShadow: [
                                                  //           BoxShadow(
                                                  //               color: !ThemeController
                                                  //                       .to
                                                  //                       .getIsDarkMode
                                                  //                   ? containerColorDarkTheme
                                                  //                       .withOpacity(
                                                  //                           .6)
                                                  //                   : containerColorLightTheme
                                                  //                       .withOpacity(
                                                  //                           .6),
                                                  //               offset:
                                                  //                   Offset(-2, -2),
                                                  //               // spreadRadius: 2,
                                                  //               blurRadius: 2)
                                                  //         ],
                                                  //         color: ThemeController
                                                  //                 .to.getIsDarkMode
                                                  //             ? containerColorDarkTheme
                                                  //             : containerColorLightTheme,
                                                  //         borderRadius:
                                                  //             BorderRadius.horizontal(
                                                  //                 left:
                                                  //                     Radius.circular(
                                                  //                         35))),
                                                  //     child: RotatedBox(
                                                  //         quarterTurns: 1,
                                                  //         child: Center(
                                                  //             // color: Colors.red,
                                                  //             child: Text(
                                                  //           "Chatbot".tr,
                                                  //           style: TextStyle(
                                                  //             color: mainColor,
                                                  //             fontWeight:
                                                  //                 FontWeight.bold,
                                                  //           ),
                                                  //         )))),
                                                  ),
                                            )
                                          : SizedBox()),
                                          Positioned(
                                            bottom: 0,
                                            child: Container(width: Get.width,height:Platform.isIOS?37: 27,color: ThemeController.to.getIsDarkMode?mainColorDarkTheme:mainColor,))
                                    ],
                                  ),
                  ),
                )),
          ),
          Obx(
  () =>controller.surveys.isEmpty || controller.survey.value.questions.isEmpty
      ? const SizedBox()
      : Positioned.fill(
          child: Scaffold(
            backgroundColor: Colors.black.withOpacity(.7),
            body: Stack(
              children: [
                // GetBuilder<HomeController>(builder: (con_) {
                  // final question = con_.activeQues().value;

                  // return 
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      width: Get.width * .85,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        color: ThemeController.to.getIsDarkMode
                            ? containerColorDarkTheme
                            : containerColorLightTheme,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header
                          Container(
                            decoration: BoxDecoration(
                              color: ThemeController.to.getIsDarkMode
                                  ? mainColorDarkTheme
                                  : mainColor,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(15.r),
                              ),
                            ),
                            padding: EdgeInsets.all(15.r),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "user_survey".tr,
                                  style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.grey
                                        : Colors.white,
                                    fontSize: 15.sp,
                                  ),
                                ),
                                Text(
                                  "appricate_your_feedback".tr,
                                  style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.grey
                                        : Colors.white70,
                                  ),
                                ),
                                SizedBox(height: 5.h),
                                DynamicLines(
                                  activeIndex: controller.surveyindex.value,
                                  count: controller.survey.value.questions.length,
                                )
                              ],
                            ),
                          ),

                          SizedBox(height: 10.h),

                          // Question Text
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              controller.activeQues().value.questionText,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),

                          SizedBox(height: 15.h),

                          // Options Widget Based on Type
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: controller.activeQues().value.type == 0
                                ? SurveyRating()
                                : controller.activeQues().value.type == 1
                                    ? SurveyQuestionOptions()
                                    : SurveyOpenText(),
                          ),

                          SizedBox(height: 15.h),

                          // Buttons
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                        onPressed: controller.skipSurvey,
                                        child: Text(
                                          "skip".tr,
                                          style: TextStyle(
                                              fontSize: 15.sp,
                                              color: Colors.grey),
                                        ),
                                      ),
                                InkWell(
                                  onTap: controller.nextSurvey,
                                  child: Material(
                                    elevation: 5,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 6.h, horizontal: 20.w),
                                      decoration: BoxDecoration(
                                        color: ThemeController.to.getIsDarkMode
                                            ? mainColorDarkTheme
                                            : mainColor,
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                      ),
                                      child: Text(
                                        controller.surveyindex.value + 1 ==
                                                controller.survey.value.questions.length
                                            ? "submit".tr
                                            : "next".tr,
                                        style: TextStyle(
                                          color:
                                              ThemeController.to.getIsDarkMode
                                                  ? Colors.grey
                                                  : Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                // }),
              ],
            ),
          ),
        ),
),

          Obx(
            () => controller.getShowTour()
                ? controller.getIsLoading()
                    ? SizedBox()
                    : Positioned.fill(
                        child: Scaffold(
                            backgroundColor: Colors.black.withOpacity(.7),
                            body: SafeArea(
                              child: Stack(
                                children: [
                                  GetBuilder<HomeController>(builder: (con_) {
                                    return Positioned(
                                      left: 20,
                                      right: 20,
                                      top: con_.getTour().value.top,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          con_.getTour().value.hasArrow
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .keyboard_double_arrow_down_rounded,
                                                      size: 50,
                                                      color: Colors.white,
                                                    ),
                                                    SizedBox(
                                                        width: con_
                                                            .getTour()
                                                            .value
                                                            .start),
                                                  ],
                                                )
                                              : SizedBox(),
                                          GestureDetector(
                                            onTap: con_.nextTour,
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 10.h,
                                                  horizontal: 15.w),
                                              width: Get.width - 40,
                                              // height: 400,
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(25)),
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/png/tour.png",
                                                    width: Get.width - 250,
                                                  ),
                                                  SizedBox(
                                                    height: 15.h,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        con_
                                                            .getTour()
                                                            .value
                                                            .title
                                                            .tr,
                                                        style: TextStyle(
                                                            color: mainColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 14.sp),
                                                        textAlign:
                                                            TextAlign.start,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        con_
                                                            .getTour()
                                                            .value
                                                            .subtitle
                                                            .tr,
                                                        style: TextStyle(
                                                            // color: mainColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 13.sp),
                                                        textAlign:
                                                            TextAlign.start,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  ),
                                                  Text(
                                                    con_.getTour().value.body.tr,
                                                    style: TextStyle(
                                                        color: Colors.grey[800],
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 11.sp),
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        "step".tr +
                                                            " ${con_.getTourIndex() + 1} " +
                                                            "of".tr +
                                                            " 7",
                                                        style: TextStyle(
                                                            color:
                                                                Colors.grey[700]),
                                                      ),
                                                      ElevatedButton(
                                                          style: ButtonStyle(
                                                              backgroundColor:
                                                                  MaterialStateProperty
                                                                      .resolveWith(
                                                                          (states) =>
                                                                              mainColor)),
                                                          onPressed: () =>
                                                              con_.nextTour(),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Text(
                                                              "next".tr,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                          )),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          controller.getTour().value.islast
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .keyboard_double_arrow_up_rounded,
                                                      size: 50,
                                                      color: Colors.white,
                                                    ),
                                                    SizedBox(
                                                        width: controller
                                                            .getTour()
                                                            .value
                                                            .start),
                                                  ],
                                                )
                                              : SizedBox(),
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            )),
                      )
                : SizedBox(),
          ),
        ],
      );
    });
  }

  Widget SurveyRating() {
  return RatingBar(
    alignment: Alignment.center,
    filledIcon: Icons.star,
    emptyIcon: Icons.star_border,
    onRatingChanged: (value) =>
        controller.SurveyRating.value = value.toInt(),
    maxRating: 5,
  );
}


  Widget SurveyQuestionOptions() {
  return GetBuilder<HomeController>(builder: (con_) {
    final question = con_.activeQues().value;

    return Column(
      children: question.options
          .map(
            (e) => SizedBox(height: 35,
              child: RadioListTile<int>(
                
                value: e.id,
                groupValue: con_.selectedAnswer,
                onChanged: (value) {
                  con_.selectedAnswer = e.id;
                  con_.update();
                },
                title: Text(e.text),
              ),
            ),
          )
          .toList(),
    );
  });
}


  Widget SurveyOpenText() {
  return Obx(
    () => TextField(
      controller: controller.surveyOpenText.value,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: "write_your_feedback".tr,
        hintStyle: TextStyle(color: greyColor),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: greyColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: greyColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: greyColor, width: 1),
        ),
      ),
    ),
  );
}
}

// class ChatBotWidget extends GetView<HomeController> {
//   const ChatBotWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Track loading state

//     return Stack(
//       children: [
//         Container(
//           margin: EdgeInsets.fromLTRB(40.w, 40.h, 10.w, 170.h),
//           padding: EdgeInsets.all(15),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(30),
//             color: ThemeController.to.getIsDarkMode
//                 ? containerColorDarkTheme
//                 : containerColorLightTheme,
//             boxShadow: [
//               BoxShadow(
//                 offset: Offset(3, 5),
//                 blurRadius: 2,
//                 color: !ThemeController.to.getIsDarkMode
//                     ? containerColorDarkTheme.withOpacity(.6)
//                     : containerColorLightTheme.withOpacity(.6),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Expanded(
//                 child: Stack(
//                   children: [
//                     InAppWebView(

//                       initialUrlRequest: URLRequest(
//                         url: Uri.parse(
//                             "https://app.fastbots.ai/embed/cm7bs96ho0f5osvk4nbfn0qz4"),
//                       ),
//                       onLoadStart: (controller_, url) {
//                         controller.isChatBotLoading.value = true; // Show loader
//                       },
//                       onLoadStop: (controller_, url) {
//                         controller.isChatBotLoading.value =
//                             false; // Hide loader
//                       },
//                     ),
//                     Obx(() {
//                       return controller.isChatBotLoading.value
//                           ? Center(
//                               child: LoadingLogoWidget(),
//                             )
//                           : SizedBox.shrink();
//                     }),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Positioned(
//           top: 40.h,
//           right: 15.w,
//           child: IconButton(
//             onPressed: controller.toggleChat,
//             icon: Icon(
//               Icons.close,
//               color: mainColor,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

class ChatBotWidget extends GetView<HomeController> {
  const ChatBotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final WebViewController webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse("https://app.fastbots.ai/embed/cm7bs96ho0f5osvk4nbfn0qz4"),
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            controller.isChatBotLoading.value = true;
          },
          onPageFinished: (url) {
            controller.isChatBotLoading.value = false;
          },
        ),
      );

    return Stack(
      children: [
        Container(
          margin: EdgeInsets.fromLTRB(20.w, 40.h, 10.w, 120.h),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
            boxShadow: [
              BoxShadow(
                offset: Offset(3, 5),
                blurRadius: 2,
                color: !ThemeController.to.getIsDarkMode
                    ? containerColorDarkTheme.withOpacity(.6)
                    : containerColorLightTheme.withOpacity(.6),
              ),
            ],
          ),
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    WebViewWidget(controller: webController),
                    Obx(() {
                      return controller.isChatBotLoading.value
                          ? Center(child: LoadingLogoWidget())
                          : SizedBox.shrink();
                    }),
                    Positioned(
                      bottom: 0,
                      child: Container(width: Get.width,height: 25,color: Colors.white,))
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 40.h,
          right: 15.w,
          child: IconButton(
            onPressed: controller.toggleChat,
            icon: Icon(
              Icons.close,
              color: mainColor,
            ),
          ),
        ),
      ],
    );
  }
}

class DynamicLines extends StatelessWidget {
  final int count; // Total number of lines
  final int activeIndex; // Which line is active

  const DynamicLines(
      {super.key, required this.count, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 6,
            decoration: BoxDecoration(
              color: index <= activeIndex ? Colors.white : Colors.white38,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
      }),
    );
  }
}
