import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'package:fundbucks/app/Service/ScreenshotProtectionService.dart';
import 'package:fundbucks/app/Service/push_service.dart';
import 'package:fundbucks/app/data/models/survey/survey_answer.dart';
import 'package:fundbucks/app/data/models/survey/survey_model.dart';
import 'package:fundbucks/app/modules/edit_profile/bindings/edit_profile_binding.dart';
import 'package:fundbucks/app/modules/marketing/views/marketing_view.dart';
import 'package:fundbucks/generated/inAppReview.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';
import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/edit_profile/providers/user_provider.dart';
import 'package:fundbucks/app/modules/gateway_detail/views/gateway_detail_view.dart';
import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/contact_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/report_controller.dart';
import 'package:fundbucks/app/modules/home/providers/auth_provider.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/routes/app_pages.dart';
import 'package:fundbucks/app/utils/laravel_echo/laravel_echo.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/generated/assets.gen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;
import 'package:local_auth/local_auth.dart';
import 'package:open_store/open_store.dart';
// import 'package:pusher_client/pusher_client.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import 'package:timezone/standalone.dart' as tz;
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';
// import 'package:in_app_review/in_app_review.dart';
import '../../../widgets/snack_Bar_Awesome_widget.dart';
import '../../edit_profile/controllers/edit_profile_controller.dart';
import '../Model/tour.dart';
import '../views/account_page_view.dart';
import '../views/operation_page_view.dart';
import '../views/profile_page_view.dart';
import '../views/report_page_view.dart';

class HomeController extends GetxController
    with WidgetsBindingObserver, GetSingleTickerProviderStateMixin {
  var index = 2.obs;
  // var previousIndex = 0.obs;
  final presistentData = PresistentData();
  PageController pageController = PageController(initialPage: 2);
  var isThereNotification = false.obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var isAlertLoading = false.obs;

  var alerts = <Alert>[].obs;

  Rx<User?> user = User().obs;
  RxBool isChatBotLoading = false.obs;
  final AuthProvider authProvider;

  HomeController({required this.authProvider});

  // final contactController = Get.find<ContactController>();

  var channel = null;

  var isThereNewUpdate = false.obs;

  var newAppVersion = ''.obs;
  var newAppDesc = ''.obs;
  var mustUpdate = false.obs;
  var appleAppId = ''.obs;
  int? profileSectionIndex;

  int getIndex() {
    final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';
    Future.delayed(Duration(milliseconds: 200), () {
      delayIndex.value = index.value;
    });
    if (!isAr) {
      return 4 - index.value;
    }
    return index.value;
  }

  bool isSelected(int index) => index == this.index.value;
  RxInt delayIndex = 2.obs;
  void setIsLoading(bool value) => isLoading.value = value;
  bool getIsLoading() => isLoading.value;

  void setIsError(bool value) => isError.value = value;
  bool getIsError() => isError.value;

  User? getUser() => user.value;
  void setUser(User? user) => this.user.value = user;
  RxInt passport_status = 5.obs;
  RxInt passport_required = 5.obs;
  void setIsThereNotification(bool value) => isThereNotification.value = value;
  bool getIsThereNotification() => isThereNotification.value;
  final activeLocalAuth = true.obs;
  static final LocalAuthentication _auth = LocalAuthentication();
  bool _authInProgress = false;
  Timer? _pauseTimer;
  ScrollController controllerEditeProfile = ScrollController();
  RxInt currentActivePlan_id = 0.obs;
  void setCurrentActivePlan_id(int id) => currentActivePlan_id.value = id;
  int getActivePlan_id() => currentActivePlan_id.value;
  RxInt currentTourIndex = 0.obs;

  void incressTourIndex() => currentTourIndex.value++;
  int getTourIndex() => currentTourIndex.value;
  RxBool showTour = false.obs;
  void setShowTour(bool value) => showTour.value = value;
  bool getShowTour() => showTour.value;
final RxBool showLabels = true.obs;

bool handleScroll(ScrollNotification n) {
  if (n is UserScrollNotification) {
    if (n.direction == ScrollDirection.reverse && showLabels.value) {
      showLabels.value = false;          // scrolling down → collapse
    } else if (n.direction == ScrollDirection.forward && !showLabels.value) {
      showLabels.value = true;           // scrolling up → expand
    }
  }
  return false;
}
  void nextTour() {
    print(Get.height);
    // setShowTour(false);
    if (getTourIndex() < tours.length - 1) {
      incressTourIndex();
    } else {
      presistentData.writeIsShowTour(false);
      setShowTour(false);
    }
    update();
  }

  isFirstTime() {
    if (presistentData.getIsShowTour() == null) {
      presistentData.writeIsShowTour(true);
      setShowTour(true);
      return true;
    }
    setShowTour(presistentData.getIsShowTour()!);
    return presistentData.getIsShowTour()!;
  }

  Rx<Tour> getTour() {
    return tours[getTourIndex()].obs;
  }

  static Future<bool> hasBiometrics() async {
    try {
      return await _auth.canCheckBiometrics;
    } on PlatformException catch (e) {
      print("Error checking biometrics: ${e.message}");
      return false;
    }
  }

  static Future<List<BiometricType>> getBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      print("Error getting biometrics: ${e.message}");
      return <BiometricType>[];
    }
  }

  Future<bool> authenticate() async {
    final isAvailable = await hasBiometrics();
    if (!isAvailable) return false;

    try {
      _authInProgress = true;
      final authenticated = await _auth.authenticate(
        localizedReason: 'Scan your fingerprint',
        options: const AuthenticationOptions(
          useErrorDialogs: true,
          stickyAuth: true,
        ),
      );
      _authInProgress = false;
      return authenticated;
    } on PlatformException catch (e) {
      _authInProgress = false;
      print("Authentication error: ${e.message} (${e.code})");
      return false;
    }
  }

  RxBool startAuth = false.obs;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive) {
      // startAuth.value = false;
      // _pauseTimer!.cancel();
      print("sssssssssssssssss");
      // fromInactive = true;
    } else if (state == AppLifecycleState.paused) {
      initLocalAuth();
      if (activeLocalAuth.isTrue) {
        _pauseTimer = Timer(Duration(seconds: 10), () {
          _pauseTimer = null; // Invalidate the timer after 1 minute
          startAuth.value = true;
          print(startAuth);
        });
      }

      print("qqqqqqqqqqqqqqq");
    } else if (state == AppLifecycleState.resumed) {
      if (activeLocalAuth.isTrue) {
        print("=++++++++${startAuth.value}");
        if (_pauseTimer != null && _pauseTimer!.isActive) {
          // Cancel the timer if it's still active
          startAuth.value = false;
          _pauseTimer!.cancel();
        } else {
          // Proceed with authentication if the timer is not active (meaning more than 1 minute has passed)
          if (startAuth.isTrue) {
            print("================");
            print(_authInProgress);
            if (_authInProgress) {
              _authInProgress = false; // Cancel the ongoing authentication
            } else {
              print("qqqqqqqqqwwwwwwwwwwwwwwwwdddddddddddddddd");
              await _handleAuthentication().then((value) {
                if (value) {
                  return;
                }
              });
            }
          }
        }
      }
    }
  }

  Future<bool> _handleAuthentication() async {
    // _pauseTimer = Timer(Duration(seconds: 3), () {
    //   _pauseTimer = null; // Invalidate the timer after 1 minute
    // });
    await authenticate().then((value) async {
      if (value) {
        startAuth.value = false;
        return value;
        // Get.back();
      } else {
        // print(value);
        Get.back();
        await _handleAuthentication().then((value_) {
          if (value_) {
            startAuth.value = false;

            // break;
          }
          return value;
        });
      }
    });
    return false;
  }

  final reviewService = ReviewService();
  void someUserAction() async {
    // Call this function to request a review
    await reviewService.requestReview();
    print("7687878686877");
    print("7687878686877");
  }

  RxBool isChatVisible = false.obs;

  void toggleChat() => isChatVisible.toggle();
  void closeChat() => isChatVisible.value = false;
  RxBool isChangingWallet = false.obs;
  bool getIsChangingWallter() => isChangingWallet.value;
  void setIsChangingWallet(bool value) => isChangingWallet.value = value;
  @override
  void onInit() {
    // _opacityController = AnimationController(
    //   vsync: this,
    //   animationBehavior: AnimationBehavior.preserve,

    //   duration: Duration(milliseconds: 400), // Duration of opacity change
    // );
    // opacityAnimation =
    //     Tween<double>(begin: 1.0, end: 0.2).animate(_opacityController);
    //  Get.putAsync<PushService>(() async => PushService().init(verbose: false));

    isFirstTime();
    // setUser(user.value);
    // passport_status.value = getUser()?.passport_status ?? 5;
    WidgetsBinding.instance.addObserver(this);
    checkUpdate();
    someUserAction();
    getUserApi();
    getSurvey();
    // websocket();
    print("asyd: ${passport_status.value}");
    getAlerts();
    super.onInit();
  }

  void getAlerts() {
    showAlerts();

    authProvider.getAlerts().then((value) {
      if (value.statusCode == 200) {
        print(value.body);
        final alertList = AlertList.fromJson(value.body);
        alerts.value = alertList.data ?? [];
        if (alerts.length > 0) {
          showAlerts();
        }
      } else {
        print("Not Working Alert");
      }
    });
  }

  void showAlerts() {
    // showAlertDialogWithImage(
    //     2,
    //     "العطلة الرسمية للأسواق الامريكية",
    //     "اليوم الاثنين الموافق 20 يناير 2025م عطلة رسمية في الاسواق الامريكية بمناسبة \"يوم مارتن لوثر كينج جونيور",
    //     "https://bkacontent.com/wp-content/uploads/2016/06/Depositphotos_31146757_l-2015.jpg");
    for (var alert in alerts.reversed) {
      // var now = tz.TZDateTime.now(kuwaitTimezoneLocation);
      // if (alert.deleteAt == null) {
      //   if (now.isAfter(alert.deleteAt!)) {
      if (alert.image != null && alert.image!.isNotEmpty) {
        showAlertDialogWithImage(
            alert.id, alert.title, alert.description, alert.image);
      } else {
        showAlertDialog(alert.id, alert.title, alert.description);
      }
      // continue;
      //   }
      // }

      // return;
    }
  }

  void showAlertDialog(id, title, description) {
    readAlert(id);
    Get.dialog(
      barrierDismissible: !isAlertLoading.value,
      Obx(
        () => WillPopScope(
          onWillPop: () async {
            if ((Get.isDialogOpen ?? false)) {
              Get.close(1);
            }
            return !isAlertLoading.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.h, vertical: 10.h),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    decoration: BoxDecoration(
                      color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor.withOpacity(.39)
                            : greyColor,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Assets.images.png.alert.image(
                                width: 135.w,
                                // height: 120.h,
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            children: [
                              Container(
                                width: 5,
                                height: 40,
                                color: mainColor,
                              ),
                              Expanded(
                                // flex: 40,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Text(
                                    title ?? '',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              Container(
                                // width: 20,
                                width: 5,
                                height: 40,
                                color: mainColor,
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Container(
                            constraints: BoxConstraints(
                              maxHeight: 350.h,
                            ),
                            decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey[600]!)),
                            child: Scrollbar(
                              thumbVisibility: true,
                              child: SingleChildScrollView(
                                padding: EdgeInsets.all(8),
                                child: HtmlWidget(
                                  description ?? '',
                                  factoryBuilder: () => MyHtmlWidgetFactory(),
                                  onTapUrl: (url) async {
                                    if (await canLaunchUrl(Uri.parse(url))) {
                                      return await launchUrl(
                                        Uri.parse(url),
                                        mode: LaunchMode.externalApplication,
                                      );
                                    } else {
                                      return false;
                                      // throw 'Could not launch $url';
                                    }
                                  },
                                  textStyle: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Text(
                          //   description ?? '',
                          //   style: TextStyle(
                          //     fontSize: 11.sp,
                          //     fontWeight: FontWeight.w500,
                          //   ),
                          //   textAlign: TextAlign.center,
                          // ),
                          SizedBox(height: 30.h),
                          //Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              isAlertLoading.value
                                  ? SizedBox(
                                      width: 10.w,
                                      height: 10.h,
                                      child: Center(
                                          child: CircularProgressIndicator()),
                                    )
                                  : Expanded(
                                      child: Container(
                                        // margin: EdgeInsets.only(
                                        //     left: 10.w, right: 10.w, bottom: 10.h),
                                        child: TextButton(
                                          onPressed: () => readAlert(id, true),
                                          style: TextButton.styleFrom(
                                            // minimumSize: const Size.fromHeight(50),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            // primary: mainColor,
                                            backgroundColor:
                                                ThemeController.to.getIsDarkMode
                                                    ? mainColorDarkTheme
                                                    : mainColor,
                                          ),
                                          child: Center(
                                            child: Text(
                                              'close'.tr,
                                              style: TextStyle(
                                                //fontFamily: FontFamily.inter,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                              SizedBox(width: 10.w),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showAlertDialogWithImage(id, title, description, image) {
    readAlert(id);
    Get.dialog(
      barrierDismissible: !isAlertLoading.value,
      Obx(
        () => WillPopScope(
          onWillPop: () async {
            if ((Get.isDialogOpen ?? false)) {
              Get.close(1);
            }
            return !isAlertLoading.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Material(
                color: Colors.transparent,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 30.h),
                  decoration: BoxDecoration(
                    color: mainColor,
                    // color: ThemeController.to.getIsDarkMode
                    //     ? containerColorDarkTheme
                    //     : containerColorLightTheme,
                    borderRadius: BorderRadius.circular(25.r),
                    border: Border.all(
                      color: ThemeController.to.getIsDarkMode
                          ? greyColor.withOpacity(.39)
                          : greyColor,
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 30.h, vertical: 10.h),
                        child: Column(
                          children: [
                            Text(
                              title ?? '',
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 20.h),
                            Container(
                              constraints: BoxConstraints(
                                maxHeight: 350.h,
                              ),
                              child: Scrollbar(
                                thumbVisibility: true,
                                child: SingleChildScrollView(
                                  padding: EdgeInsets.all(8),
                                  child: HtmlWidget(
                                    description ?? '',
                                    factoryBuilder: () => MyHtmlWidgetFactory(),
                                    onTapUrl: (url) async {
                                      if (await canLaunchUrl(Uri.parse(url))) {
                                        return await launchUrl(
                                          Uri.parse(url),
                                          mode: LaunchMode.externalApplication,
                                        );
                                      } else {
                                        return false;
                                        // throw 'Could not launch $url';
                                      }
                                    },
                                    textStyle: TextStyle(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                            // Text(
                            //   description ?? '',
                            //   style: TextStyle(
                            //     fontSize: 11.sp,
                            //     fontWeight: FontWeight.w500,
                            //   ),
                            //   textAlign: TextAlign.center,
                            // ),
                            SizedBox(height: 10.h),
                            //Buttons
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 30.h, vertical: 10.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            isAlertLoading.value
                                ? SizedBox(
                                    width: 10.w,
                                    height: 10.h,
                                    child: Center(
                                        child: CircularProgressIndicator()),
                                  )
                                : Expanded(
                                    child: Container(
                                      // margin: EdgeInsets.only(
                                      //     left: 10.w, right: 10.w, bottom: 10.h),
                                      child: TextButton(
                                        onPressed: () => readAlert(id, true),
                                        style: TextButton.styleFrom(
                                          // minimumSize: const Size.fromHeight(50),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(25),
                                          ),
                                          // primary: mainColor,
                                          backgroundColor:
                                              ThemeController.to.getIsDarkMode
                                                  ? containerColorDarkTheme
                                                  : containerColorLightTheme,
                                        ),
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 30),
                                            child: Text(
                                              'close'.tr,
                                              style: TextStyle(
                                                //fontFamily: FontFamily.inter,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.bold,
                                                color: mainColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                            SizedBox(width: 10.w),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Container(
                        // constraints: BoxConstraints(
                        //   maxHeight: 250,
                        // ),
                        height: 250,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(25.r),
                            ),
                            image: DecorationImage(
                                image: NetworkImage(image), fit: BoxFit.fill)),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void readAlert(id, [bool canClose = false]) {
    isAlertLoading.value = true;
    authProvider.readAlert(id).then((value) {
      isAlertLoading.value = false;
      if ((Get.isDialogOpen ?? false) && canClose) {
        Get.close(1);
      }
    });
  }

  RxInt surveyindex = 0.obs;

  RxList<Survey> surveys = <Survey>[].obs;
  Rx<Survey> survey = Survey(
    id: 0,
    title: '',
    description: '',
    isActive: 0,
    createdAt: '',
    updatedAt: '',
    questions: [],
  ).obs;
  Rx<SurveyAnswerModel> surveyAnswerModel = SurveyAnswerModel(0, []).obs;

  void getSurvey() {
    authProvider.getSurvey().then((value) {
      print("TTTTTTTTTTTTTTTTTTTTTTTTTTT");
      print(value.body);
      if (value.statusCode == 200) {
        // final Map<String, dynamic> decoded = value.body;
        print("TTTTTTTTTTTTTTTTTTTTTTTTTTT");

        final List<dynamic> jsonData = value.body;
        print("TTTTTTTTTTTTTTTTTTTTTTTTTTT");

        surveys.value = jsonData
            .map((q) => Survey.fromJson(q as Map<String, dynamic>))
            .toList();
        print("TTTTTTTTTTTTTT22TTTTTTTTTTTTT");

        if (surveys.isNotEmpty) {
          survey.value = surveys.first;
          createAnswerModel();
        }

        print("Surveys Count: ${survey.isNull}");
      }
    });
  }

  void createAnswerModel() {
    surveyAnswerModel.value.answers.clear();

    if (survey.value.questions.isNotEmpty) {
      surveyAnswerModel.value.survey_id = survey.value.id;
      for (SurveyQuestion survQ in survey.value.questions) {
        surveyAnswerModel.value.answers.add(Ans(survQ.id, null));
      }
    }

    update();
  }

  RxInt SurveyRating = 9.obs;
  Rx<TextEditingController> surveyOpenText = TextEditingController().obs;
  int selectedAnswer = -1;

  void nextSurvey() {
    // if (surveyindex.value < survey.value.questions.length) {
    final current = activeQues().value;
    // ✅ Save answers based on type
    if (current.type == 0) {
      if (SurveyRating.value == 9) return;
      surveyAnswerModel.value.answers
          .where((a) => a.question_id == current.id)
          .first
          .answer = SurveyRating.value;
    }

    if (current.type == 2) {
      if (surveyOpenText.value.text.trim().isEmpty) return;
      surveyAnswerModel.value.answers
          .where((a) => a.question_id == current.id)
          .first
          .answer = surveyOpenText.value.text;
      print("text done");
    }

    if (current.type == 1) {
      if (selectedAnswer == -1) return;
      surveyAnswerModel.value.answers
              .where((a) => a.question_id == current.id)
              .first
              .answer =
          current.options
              .where((element) => element.id == selectedAnswer)
              .first
              .text;
    }

    // ✅ Reset state for next question
    selectedAnswer = -1;
    surveyOpenText.value.clear();
    SurveyRating.value = 9;
    if (surveyindex.value + 1 < survey.value.questions.length) {
      surveyindex.value++;
      print("index: ${surveyindex.value}");
      print("lenght: ${survey.value.questions.length}");
    } else {
      print(json.encode(surveyAnswerModel.value.toJson()));
      survey.value.questions = [];
      surveys.value = [];
      surveyindex.value = 0;

      authProvider.setFeedback(surveyAnswerModel.value.toJson()).then((value) {
        if (value.statusCode == 200) {
          SnackBarWidgetAwesome("success".tr, "Thank_you_for_your_feedback".tr);
        } else {
          SnackBarWidgetAwesomeError(
              "error".tr, "Sorry_your_feedback_didnt_sent".tr);
        }
      });
    }

    update();
  }

  Rx<SurveyQuestion> activeQues() =>
      survey.value.questions[surveyindex.value].obs;
  void skipSurvey() {
    survey.value.questions = [];
    surveys.value = [];
    surveyindex.value = 0;
  }

  void checkUpdate() {
    authProvider.checkUpdate().then((value) async{
      if (value.statusCode == 200) {
        print(value.body);
        final isAndroid = (defaultTargetPlatform == TargetPlatform.android);
        // if (value.body['data']['screen'] == 0) {
        //   disableScreenshotProtection(isAndroid);
        // } else {
        //   enableScreenshotProtection(isAndroid);
        // }
        final screenValue = value.body['data']['screen'];
        final screenshotProtectionEnabled = screenValue != 0;
        Get.find<PresistentData>()
            .writeScreenshotProtectionEnabled(screenshotProtectionEnabled);
        if (!screenshotProtectionEnabled) {
          await ScreenshotProtectionService.disableScreenshotProtection();
        } else {
          ScreenshotProtectionService.enableScreenshotProtection();
        }
        if ((isAndroid
                ? value.body['data']['version']
                : value.body['data']['apple_version']) ==
            null) {
          return;
        }
        newAppVersion.value = (isAndroid
            ? value.body['data']['version']
            : value.body['data']['apple_version']) as String;
        newAppDesc.value = ((isAndroid
                ? value.body['data']['desc']
                : value.body['data']['apple_desc']) ??
            '') as String;
        mustUpdate.value = (isAndroid
            ? value.body['data']['must_update']
            : value.body['data']['apple_must_update']) as bool;
        appleAppId.value = (value.body['data']['apple_app_id'] ?? '') as String;

        isThereNewUpdate.value = checkIsThereNewUpdate(newAppVersion.value);
        if (isThereNewUpdate.value) {
          _showUpdateDiaolog();
        }
      }
    });
  }

  bool checkIsThereNewUpdate(version) {
    return appVersion.compareTo(version) != 0;
  }

  void _showUpdateDiaolog() {
    Get.dialog(
      barrierDismissible: !mustUpdate.value,
      WillPopScope(
        onWillPop: () async {
          return !mustUpdate.value;
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.h, vertical: 10.h),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: ThemeController.to.getIsDarkMode
                          ? greyColor.withOpacity(.39)
                          : greyColor,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Text(
                          'new_update'.tr,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          newAppDesc.value,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 30.h),
                        //Buttons
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                // margin: EdgeInsets.only(
                                //     left: 10.w, right: 10.w, bottom: 10.h),
                                child: TextButton(
                                  onPressed: () {
                                    OpenStore.instance.open(
                                      appStoreId: appleAppId
                                          .value, // AppStore id of your app for iOS
                                      androidAppBundleId:
                                          'com.fundbucks.app', // Android app bundle package name
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    // minimumSize: const Size.fromHeight(50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    // primary: mainColor,
                                    backgroundColor:
                                        ThemeController.to.getIsDarkMode
                                            ? mainColorDarkTheme
                                            : mainColor,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'update_version'.tr,
                                      style: TextStyle(
                                        //fontFamily: FontFamily.inter,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            !mustUpdate.value
                                ? Expanded(
                                    child: Container(
                                      // margin: EdgeInsets.only(
                                      //     left: 10.w,
                                      //     right: 10.w,
                                      //     bottom: 10.h),
                                      child: TextButton(
                                        onPressed: () {
                                          // Get.clo(1);
                                          if (Get.isDialogOpen ?? false) {
                                            Get.back(closeOverlays: true);
                                          }
                                        },
                                        style: TextButton.styleFrom(
                                          // minimumSize:
                                          //     const Size.fromHeight(50),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          // primary: mainColor,
                                          backgroundColor: Colors.grey[300],
                                        ),
                                        child: Center(
                                          child: Text(
                                            'maybe_later'.tr,
                                            style: TextStyle(
                                              //fontFamily: FontFamily.inter,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: ThemeController
                                                      .to.getIsDarkMode
                                                  ? mainColorDarkTheme
                                                  : mainColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox.shrink(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPassPortDiaolog() {
    print("I am Opeeeeeeeeeeeeeeeeeeeeeeeen");
    Get.dialog(
      barrierDismissible: false,
      WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.h, vertical: 10.h),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: ThemeController.to.getIsDarkMode
                          ? greyColor.withOpacity(.39)
                          : greyColor,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Text(
                          'acction_requird'.tr,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          'passprot_requird'.tr,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 30.h),
                        //Buttons
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                // margin: EdgeInsets.only(
                                //     left: 10.w, right: 10.w, bottom: 10.h),
                                child: TextButton(
                                  onPressed: () {
                                    Get.back(closeOverlays: true);

                                    Get.toNamed(Routes.EDIT_PROFILE);
                                    _scrollToMiddle();
                                    setIndex(4);
                                    // OpenStore.instance.open(
                                    //   appStoreId: appleAppId
                                    //       .value, // AppStore id of your app for iOS
                                    //   androidAppBundleId:
                                    //       'com.fundbucks.app', // Android app bundle package name
                                    // );
                                  },
                                  style: TextButton.styleFrom(
                                    // minimumSize: const Size.fromHeight(50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    // primary: mainColor,
                                    backgroundColor:
                                        ThemeController.to.getIsDarkMode
                                            ? mainColorDarkTheme
                                            : mainColor,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'upload_passport'.tr,
                                      style: TextStyle(
                                        //fontFamily: FontFamily.inter,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void websocket() {
    print("121212121212121");
    // LaravelEcho.init(token: presistentData.getAuthToken()!);
    print("121212121212121");
  }

  final push = Get.find<PushService>();
  updateToken() async {
    await push.updateToken(verbose: false);
    //   await FirebaseMessaging.instance.getToken().then((value) async {
    //     print('FCM Token: $value');
    //     SnackBarWidgetAwesomeWarning("FCM Token", value ?? '');
    //     // setFcmToken(value ?? '');
    //     presistentData.writeFcmToken(value!);
    //     // final userProvider = Get.put(UserProvider());

    //  await   authProvider.update_tokenUser({"fcm_token": value}).then((value) {
    //       if (value.statusCode == 200) {
    //         print("dooooooooooooooooooooon");
    //         SnackBarWidgetAwesome("Done", "Token Has been seccessfully updated");
    //       } else {
    //         SnackBarWidgetAwesomeError("Error", "Not Updated: ${value.statusText??value.statusCode}");
    //         print("oppps");
    //       }
    //     });
    //   });
  }

  void getUserApi() {
    setIsLoading(true);
    final authToken = presistentData.getAuthToken();
    authProvider.getUser().then((value) {
      // Handle if the token is expired
      setIsLoading(false);
      print("999999999999999999o");
      print(value.statusCode);
      print("999999999999999999o");
      if (value.statusCode == 200) {
        pageController = PageController(initialPage: 2);
        // final baseSuccessModel = BaseSuccessModel.fromJson(value.body);
        // print(baseSuccessModel);
        // EditProfileController editProfileController = Get.find();
        try {
          final User? user = User.fromJson(value.body);
          if (user != null) {
            print("qqqqqqq");

            passport_status.value = user.passport_status!;
            passport_required.value = user.passport_required!;
            setCurrentActivePlan_id(user.plan?.id ?? 0);
            log("User Api: ${user}");
            print("ppp:${passport_status.value}");
            print("rrr:${passport_required.value}");
            Get.find<AccountController>()
                .setPortfolioSelect(user.plan!.name, isupdate: true);
            if (passport_status.value == 0) {
              SnackBarWidgetAwesomeWarning(
                "passport_update".tr,
                "passport_update_massage".tr,
                ontap: () {
                  setIndex(4);
                  Get.toNamed(Routes.EDIT_PROFILE);
                  _scrollToMiddle();
                },
              );
            } else if (passport_status.value == 3) {
              SnackBarWidgetAwesomeError(
                "passport_rejetced".tr,
                "passport_rejetced_massage".tr,
                ontap: () {
                  // Get.find<ProfileController>().setIndex(4);
                  Get.toNamed(
                    Routes.EDIT_PROFILE,
                  );
                  _scrollToMiddle();
                },
              );
            }

            // editProfileController.updateToken();
            if (passport_required.value == 1 &&
                (user.passport_status == 0 || user.passport_status == 3)) {
              _showPassPortDiaolog();
            }
            print("-----------------------");
            print(user);
            print("-----------------------");
            setUser(user);
            updateToken();
            getIsThereNewNotification();
            websocket();
            // listenUserUpdateChannel();
          }
          setIsError(false);
        } catch (e) {
          print("111111111111111111");
          print(e);
          print("111111111111111111");
          setIsError(true);
          return;
        }

        // Get.showSnackbar(GetSnackBar(
        //   title: 'success'.tr,
        //   message: 'success'.tr,
        //   duration: const Duration(seconds: 2),
        // ));
      } else if (value.statusCode == 401) {
        setIsError(true);
        // final baseErrorModel = BaseErrorModel.fromJson(value.body);
        // print(baseErrorModel);
        presistentData.writeAuthToken('');

        SnackBarWidgetAwesome('fail'.tr, 'fail'.tr, ontap: getUserApi);
        // Get.showSnackbar(GetSnackBar(
        //   title: 'fail'.tr,
        //   message: 'fail'.tr,
        //   duration: const Duration(seconds: defaultSnackbarDuration),
        //   mainButton: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 10.w),
        //     child: ElevatedButton.icon(
        //       onPressed: getUserApi,
        //       icon: Icon(Icons.refresh_outlined),
        //       label: Text('reload'.tr),
        //     ),
        //   ),
        // ));
        Get.offAndToNamed('/login');
      } else {
        setIsError(true);
        SnackBarWidgetAwesome(
          'fail'.tr,
          'something_happened'.tr,
        );
        // Get.showSnackbar(GetSnackBar(
        //   title: 'fail'.tr,
        //   message: 'something_happened'.tr,
        //   duration: const Duration(seconds: defaultSnackbarDuration),
        //   mainButton: ElevatedButton.icon(
        //     onPressed: () {},
        //     icon: Icon(Icons.refresh_outlined),
        //     label: Text('reload'.tr),
        //   ),
        // ));
      }
    });
  }

  void _scrollToMiddle() {
    // profileSectionIndex = 4;
    // Ensure the ScrollController is attached to a scroll view
    if (controllerEditeProfile.hasClients) {
      Get.find<EditProfileController>().setOnlyOneVisiblilltyTrue(3);
      Future.delayed(Duration(seconds: 1)).then((value) {
        final middlePosition =
            controllerEditeProfile.position.maxScrollExtent / 1.2;
        controllerEditeProfile.animateTo(
          middlePosition,
          duration: Duration(seconds: 1),
          curve: Curves.easeInOut,
        );
      });
    } else {
      // Retry if not yet attached
      Future.delayed(Duration(milliseconds: 100), _scrollToMiddle);
    }
    profileSectionIndex = 3;
    // Get.find<EditProfileController>().setOnlyOneVisiblilltyTrue(3);
  }

  // void listenUserUpdateChannel() {
  //   Channel channelNew =
  //       LaravelEcho.pusherClient.subscribe('private-user.${getUser()?.id}');
  //   channel = channelNew;

  //   channelNew.bind("user.updated", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("user.wallet.updated", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       _handleNewUserWalletUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("chart.updated", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleChartUpdate();
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("update.tickets", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleUpdateTickets();
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("close.ticket", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleCloseTicket();
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("update.operations", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleUpdateOperations();
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("update.reports", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleUpdateReports();
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });

  //   channelNew.bind("send.alert", (PusherEvent? event) {
  //     if (event?.data != null) {
  //       print(event?.data);
  //       _handleSendAlert(event?.data);
  //       // _handleNewUserUpdate(event!.data);
  //     }
  //   });
  // }

  // Channel getChannel() => channel;
  // import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

  // PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();

  // Future<void> listenUserUpdateChannel() async {
  //   try {
  //     final userId = getUser()?.id;
  //     if (userId == null) {
  //       print("❌ Cannot subscribe: User ID is null");
  //       return;
  //     }

  //     final channelName = 'private-user.$userId';

  //     await pusher.subscribe(channelName: channelName);

  //     // ✅ Add null-check (!) for onEvent
  //     pusher.onEvent = (PusherEvent event) {
  //       if (event.channelName != channelName)
  //         return; // filter only user channel

  //       switch (event.eventName) {
  //         case 'user.updated':
  //           if (event.data != null) _handleNewUserUpdate(event.data!);
  //           break;

  //         case 'user.wallet.updated':
  //           if (event.data != null) _handleNewUserWalletUpdate(event.data!);
  //           break;

  //         case 'chart.updated':
  //           if (event.data != null) {
  //             print("📊 Chart update: ${event.data}");
  //             _handleChartUpdate();
  //           }
  //           break;

  //         case 'update.tickets':
  //           if (event.data != null) {
  //             print("🎟 Ticket update: ${event.data}");
  //             _handleUpdateTickets();
  //           }
  //           break;

  //         case 'close.ticket':
  //           if (event.data != null) {
  //             print("❌ Close ticket: ${event.data}");
  //             _handleCloseTicket();
  //           }
  //           break;

  //         case 'update.operations':
  //           if (event.data != null) {
  //             print("⚙️ Operations update: ${event.data}");
  //             _handleUpdateOperations();
  //           }
  //           break;

  //         case 'update.reports':
  //           if (event.data != null) {
  //             print("📑 Reports update: ${event.data}");
  //             _handleUpdateReports();
  //           }
  //           break;

  //         case 'send.alert':
  //           if (event.data != null) {
  //             print("🚨 Alert: ${event.data}");
  //             _handleSendAlert(event.data!);
  //           }
  //           break;
  //       }
  //     };

  //     print("✅ Subscribed to $channelName");
  //   } catch (e) {
  //     print("❌ Error subscribing to channel: $e");
  //   }
  // }

  void _handleSendAlert(data) {
    final json = jsonDecode(data);
    final alert = Alert.fromJson(json);
    showAlertDialog(alert.id, alert.title, alert.description);
  }

  void _handleUpdateReports() {
    final reportsController = Get.find<ReportController>();
    if (reportsController.initialized) {
      reportsController.getReports();
    }
  }

  void _handleUpdateOperations() {
    final operationController = Get.find<OperationController>();
    if (operationController.initialized) {
      operationController.getOperations();
    }
  }

  void _handleUpdateTickets() {
    final contactController = Get.find<ContactController>();
    if (contactController.initialized) {
      contactController.getOpenTicket();
    }
  }

  void _handleCloseTicket() {
    final contactController = Get.find<ContactController>();
    if (contactController.initialized) {
      contactController.getAllTickets();
    }
  }

  void _handleChartUpdate() {
    final accountController = Get.find<AccountController>();
    if (accountController.initialized) {
      accountController
          .getHomePageData(accountController.getChoice().toString());
    }
  }

  void _handleNewUserUpdate(data) {
    final json = jsonDecode(data);

    final user = User.fromJson(json['user']);

    setUser(user);
    if (getUser()?.isBanned == 1) {
      presistentData.writeAuthToken('');

      SnackBarWidgetAwesome(
        'banned'.tr,
        'banned_details'.tr,
      );
      // Get.showSnackbar(GetSnackBar(
      //   title: 'banned'.tr,
      //   message: 'banned_details'.tr,
      //   duration: const Duration(seconds: defaultSnackbarDuration),
      // ));
      Get.offNamedUntil('/login', ModalRoute.withName('newlogin'));
    }
  }

  void _handleNewUserWalletUpdate(data) {
    final json = jsonDecode(data);

    var newJson = jsonEncode({
      'chart': null,
      'wallet': json['chart'],
    });

    final chart = Chart.fromJson(jsonDecode(newJson));
    print(chart);
    final accountController = Get.find<AccountController>();
    accountController.setChartWallet(chart.wallet ?? []);
  }

  void getIsThereNewNotification() {
    authProvider.isThereNotification().then((value) {
      if (value.statusCode == 200) {
        print(value.body['data'].runtimeType);
        setIsThereNotification(value.body['data'] as bool);
      }
    });
  }

  void initLocalAuth() {
    if (presistentData.getLocalAuth() == null) {
      presistentData.writeLocalAuth(true);
      activeLocalAuth.value = true;
      return;
    }
    if (presistentData.getLocalAuth()!) {
      activeLocalAuth.value = true;
      return;
    }
    activeLocalAuth.value = false;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    try {
      // LaravelEcho.instance.disconnect();
    } catch (e) {}
  }

  navigatePage(index) {
    pageController.animateToPage(index,
        duration: Duration(milliseconds: 800),
        curve: Curves.fastEaseInToSlowEaseOut);
  }

  List<Widget> allScreens = [
    // Container(
    //   child: LoadingLogoWidget(),
    // ),
    ProfilePageView(
        // key: Key("4"),
        ),

    // ContactPageView(
    //     // key: Key("3"),
    //     ),
    MarketingPage(),

    AccountPageView(
        // key: Key("0"),
        ),
    OperationPageView(
        // key: Key("2"),
        ),
    ReportPageView(
        // key: Key("1"),
        ),
    // SizedBox(),
    // SizedBox(),
  ];

  Rx<Color> walletColor() {
    return Functions.getwalletColor(getActivePlan_id()).obs;
  }

  RxString getWalletname() {
    return Get.find<AccountController>().getPortfolioSelect()!.obs;
  }

  void setIndex(value) {
    print(pageController.positions.length);
    if (pageController.positions.length == 1) {
      print("objecsdasdsadadt");
// ;      return;
    }
    // previousIndex.value = index.value;
    // index.value = newIndex;
    // Start the opacity animation
    // if (index.value != value) {
    //   _opacityController.forward().then((_) {
    //     // Once opacity reaches 0, jump to the page
    //     pageController.jumpToPage(value);

    //     // Reset opacity back to 1 after jump
    //     _opacityController.reverse();
    //   });
    // } else {}

    pageController.animateToPage(value,
        duration: Duration(milliseconds: 800),
        curve: Curves.fastEaseInToSlowEaseOut);
    index.value = value;
    if (value == 3) {
      final contactController = Get.find<ContactController>();
      if (contactController.checkIfTheresANewMessage()) {
        contactController.setIndex(1);
        // TODO: Open the ticket page if the message on one ticket
        if (contactController.checkIfMultiTicketMessages()) return;
        final index = contactController.getNewTicketHaveMessage();
        if (index == -1) return;

        final ticket = contactController.getTicket(index);
        if (ticket == null) return;

        Get.toNamed('/ticket', arguments: [
          index, // 0
          'ticket'.trParams({'id': ticket.ticket!}), // 1
          ticket.name, // 2
          ticket.subject, // 3
          intl.DateFormat('yyyy-MM-dd h:m a')
              .format(
                  ticket.createdAt ?? tz.TZDateTime.now(kuwaitTimezoneLocation))
              .toString(), // 4
          false, // 5
          ticket.status, // 6
        ]);
      }
    }
    update();
  }
}
