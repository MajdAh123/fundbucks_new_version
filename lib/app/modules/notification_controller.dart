// import 'dart:convert';
// import 'dart:developer';

// import 'package:fundbucks/app/data/models/notification.dart' as NN;

// // import 'package:app/app/utils/endpoints.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fundbucks/app/data/models/push_notification.dart';
// import 'package:fundbucks/app/data/presistent/presistent_data.dart';
// import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
// import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
// import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
// import 'package:fundbucks/app/modules/home/controllers/report_controller.dart';
// import 'package:fundbucks/app/modules/home/providers/auth_provider.dart';
// import 'package:fundbucks/app/modules/theme_controller.dart';
// import 'package:fundbucks/app/routes/app_pages.dart';
// import 'package:fundbucks/app/utils/colors.dart';
// import 'package:fundbucks/app/utils/constant.dart';
// import 'package:get/get.dart';
// import 'package:overlay_support/overlay_support.dart';
// import 'package:http/http.dart' as http;

// import 'edit_profile/providers/user_provider.dart';
// import 'home/controllers/contact_controller.dart';

// class GlobalNotificationController extends GetxController {
//   var fcmToken = ''.obs;
//   late final FirebaseMessaging _messaging;
//   final presistentData = PresistentData();

//   AndroidNotificationChannel channel = AndroidNotificationChannel(
//     'high_importance_channel', // id
//     'High Importance Notifications', // title
//     description:
//         'This channel is used for important notifications.', // description
//     importance: Importance.max,
//     playSound: true,
//     sound: const RawResourceAndroidNotificationSound('notification'),
//   );
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   String getFcmToken() => fcmToken.value;
//   void setFcmToken(String fcmToken) => this.fcmToken.value = fcmToken;

//   void registerNotification() async {
//     _messaging = FirebaseMessaging.instance;

//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       provisional: false,
//       sound: true,
//     );

//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('User granted permission');
//       FirebaseMessaging.onMessage.listen(
//         (RemoteMessage message) {
//           final presistentData = PresistentData();
//           if (presistentData.getAuthToken() != null) {
//             if (presistentData.getAuthToken()!.isNotEmpty) {
//               final homeController = Get.find<HomeController>();
//               homeController.setIsThereNotification(true);
//             }
//           }

//           AndroidNotification? android = message.notification?.android;

//           PushNotification notification = PushNotification(
//             title: message.notification?.title,
//             body: message.notification?.body,
//           );
//           log("New notification: " + (notification.title ?? ''));
//           showSimpleNotification(
//             InkWell(
//               overlayColor: MaterialStateProperty.resolveWith(
//                   (states) => Colors.transparent),
//               highlightColor: Colors.transparent,
//               onTap: () {
//                 // log(message.to);
//               },
//               child: Text(
//                 notification.title!,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w600,
//                   color: ThemeController.to.getIsDarkMode
//                       ? containerColorLightTheme
//                       : Colors.black,
//                 ),
//               ),
//             ),
//             subtitle: Text(
//               notification.body!,
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 fontWeight: FontWeight.w400,
//                 color: ThemeController.to.getIsDarkMode
//                     ? unselectedBottomBarItemColorDarkTheme
//                     : Colors.black,
//               ),
//             ),
//             background: ThemeController.to.getIsDarkMode
//                 ? containerColorDarkTheme
//                 : containerColorLightTheme,
//             duration: Duration(seconds: defaultSnackbarDuration),
//             autoDismiss: true,
//             slideDismissDirection: DismissDirection.up,
//           );

//           if (notification.title != null &&
//               notification.body != null &&
//               android != null) {
//             flutterLocalNotificationsPlugin.show(
//                 notification.hashCode,
//                 notification.title,
//                 notification.body,
//                 NotificationDetails(
//                   android: AndroidNotificationDetails(
//                     channel.id,
//                     channel.name,
//                     channelDescription: channel.description,
//                     color: mainColor,
//                     playSound: true,
//                     sound: const RawResourceAndroidNotificationSound('notification'),
//                     icon: '@drawable/ic_stat_logo_transparent',
//                   ),
//                 ));
//           }
//         },
//       );

//       FirebaseMessaging.onMessageOpenedApp
//           .listen((RemoteMessage message) async {
//         RemoteNotification? notification = message.notification;
//         AndroidNotification? android = message.notification?.android;
//         log("Clicked the notificationss");

//         if (notification != null && android != null) {
//           print("=========================");
//           // print(message.messageId);
//           // final notificationControll = Get.put(NotificationController(
//           //     notificationProvider: NotificationProvider()));
//           // await notificationControll.getNoti().then((value) {
//           //   print(value.length);
//           // });
//           List<NN.Notification> fiter = [];
//           await getNotification().then((value) {
//             fiter = value
//                 .where((element) =>
//                     element.title == notification.title &&
//                     element.description == notification.body)
//                 .toList();
//           });

//           // print(notificationControll.notificationsToUser[0].action);
//           print(fiter.last.action);
//           print("=========================");
//           if (fiter.last.action == null) {
//             Get.toNamed('/notification');
//           } else {
//             changePageUsingActions(fiter.last.action!);
//           }
//           //
//         }
//       });
//     } else {
//       print('User declined or has not accepted permission');
//     }
//   }

//   // final homeController = Get.put(HomeController(authProvider: AuthProvider()));
//   Future<List<NN.Notification>> getNotification() async {
//     String? authToken = presistentData.getAuthToken();
//     var headers = {'Authorization': "Bearer $authToken"};

//     try {
//       var uri = Uri.https("app.fundbucks.com", "/api/v1/notifications");

//       var response = await http.get(uri, headers: headers);

//       print("++++++++++++++++++++++++++");
//       print(response.body);
//       var jsonResponse = json.decode(response.body);
//       List<dynamic> jsonList = jsonResponse['data'];
//       // List<Map<String, dynamic>> jsonList = json.decode(response.body[1]);
//       List<NN.Notification> notifications = jsonList
//           .map((json) => NN.Notification.fromJson(json as Map<String, dynamic>))
//           .toList();

//       // List<NN.Notification> as = [];
//       // List<NN.Notification> notifications =
//       //     jsonList.map((json) => NN.Notification.fromJson(json)).toList();

//       print("++++++++++++++++++++++++++");
//       return notifications;
//     } catch (e) {
//       print("eeeeeeeeeeeeeee");
//       print(e);
//       print("eeeeeeeeeeeeeee");
//       return [];
//     }
//   }

//   void changePageUsingActions(String action) {
//     if (presistentData.getAuthToken() != null) {
//       if (presistentData.getAuthToken()!.isNotEmpty) {
//         // final homeController = Get.find<HomeController>();
//         final homeController =
//             Get.put(HomeController(authProvider: AuthProvider()));
//         // homeController.setIsThereNotification(true);
//         switch (action) {
//           case 'p0':
//             homeController.setIndex(0);
//             // Get.close(0);
//             break;
//           case 'p0-e':
//             homeController.setIndex(0);
//             final accountController = Get.find<AccountController>();
//             // Get.close(0);
//             accountController.scrollToItem();
//             break;
//           case 'p1':
//             homeController.setIndex(1);
//             // Get.close(0);
//             break;
//           case 'p1-e':
//             homeController.setIndex(1);
//             final reportController = Get.find<ReportController>();
//             // Get.close(0);
//             reportController.scrollToItem();
//             break;
//           case 'p2-0':
//             homeController.setIndex(2);
//             final operationController = Get.find<OperationController>();
//             operationController.setIndex(1);
//             // Get.close(0);
//             break;
//           case 'p2-0-e':
//             homeController.setIndex(2);
//             final operationController = Get.find<OperationController>();
//             operationController.setIndex(1);
//             // Get.close(0);
//             operationController.scrollToItem();
//             break;
//           case 'p2-1':
//             homeController.setIndex(2);
//             final operationController = Get.find<OperationController>();
//             operationController.setIndex(0);
//             // Get.close(0);
//             break;
//           case 'p2-1-e':
//             homeController.setIndex(2);
//             final operationController = Get.find<OperationController>();
//             operationController.setIndex(0);
//             // Get.close(0);
//             operationController.scrollToItem();
//             break;
//           case 'p3-0':
//             homeController.setIndex(3);
//             final contactController = Get.find<ContactController>();
//             contactController.selectIndex(0);
//             // Get.close(0);
//             break;
//           case 'p3-1':
//             homeController.setIndex(3);
//             final contactController = Get.find<ContactController>();
//             contactController.selectIndex(1);
//             // Get.close(0);
//             break;
//           case 'p3-2':
//             homeController.setIndex(3);
//             final contactController = Get.find<ContactController>();
//             contactController.selectIndex(2);
//             // Get.close(0);
//             break;
//           case 'p4':
//             homeController.setIndex(4);

//             // Get.close(0);
//             break;
//           case 'p5':
//             homeController.setIndex(4);
//             // Get.close(0);
//             Get.toNamed(Routes.SUPPORT_CARD);
//             break;
//           default:
//             // print("asd");
//             Get.toNamed('/notification');
//             break;
//         }
//         homeController.update();
//       }
//     }
//   }

//   getToken() async {
//     // await FirebaseMessaging.instance.getToken().then((value) async {
//     //   print('FCM Token: $value');
//     //   setFcmToken(value ?? '');
//     //   presistentData.writeFcmToken(value!);
//     //   final userProvider = Get.put(UserProvider());

//     //   userProvider.update_tokenUser({"fcm_token": value}).then((value) {
//     //     if (value.statusCode == 200) {
//     //       print("dooooooooooooooooooooon");
//     //     } else {
//     //       print("oppps");
//     //     }
//     //   });
//     // });
//   }

//   checkForInitialMessage() async {
//     RemoteMessage? initialMessage =
//         await FirebaseMessaging.instance.getInitialMessage();

//     if (initialMessage != null) {
//       final presistentData = PresistentData();
//       if (presistentData.getAuthToken() != null) {
//         if (presistentData.getAuthToken()!.isNotEmpty) {
//           final homeController = Get.find<HomeController>();
//           homeController.setIsThereNotification(true);
//         }
//       }
//       PushNotification notification = PushNotification(
//         title: initialMessage.notification?.title,
//         body: initialMessage.notification?.body,
//       );
//       showSimpleNotification(
//         Text(
//           notification.title ?? '',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: ThemeController.to.getIsDarkMode
//                 ? containerColorLightTheme
//                 : Colors.black,
//           ),
//         ),
//         subtitle: Text(
//           notification.body ?? '',
//           style: TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.w400,
//             color: ThemeController.to.getIsDarkMode
//                 ? unselectedBottomBarItemColorDarkTheme
//                 : Colors.black,
//           ),
//         ),
//         background: ThemeController.to.getIsDarkMode
//             ? containerColorDarkTheme
//             : containerColorLightTheme,
//         duration: Duration(seconds: 4),
//       );
//     }
//   }

//   @override
//   void onInit() {
//     getNotification();
//     defineNotificationVars().then((value) {
//       registerNotification();
//       checkForInitialMessage();
//     });

//     // if (presistentData.getFcmToken() == null) {
//     //   getToken();
//     // } else if (presistentData.getFcmToken()!.isEmpty) {
//     //   getToken();
//     // }
//     getToken();

//     super.onInit();
//   }

//   Future<void> defineNotificationVars() async {
//     var initializationSettingsAndroid =
//         new AndroidInitializationSettings('@drawable/ic_stat_logo_transparent');
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);

//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }

//   @override
//   void onReady() {
//     super.onReady();
//   }

//   @override
//   void onClose() {}
// }



import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:http/http.dart' as http;

import 'package:fundbucks/app/data/models/notification.dart' as NN;
import 'package:fundbucks/app/data/models/push_notification.dart';
import 'package:fundbucks/app/data/presistent/presistent_data.dart';
import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/report_controller.dart';
import 'package:fundbucks/app/modules/home/providers/auth_provider.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/routes/app_pages.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/constant.dart';
// import 'edit_profile/providers/user_provider.dart'; // only if you need it
import 'home/controllers/contact_controller.dart';

class GlobalNotificationController extends GetxController {
  // ==== CONFIG ====
  static const _channelId   = 'high_importance_channel_v3'; // new ID (avoid old cached channel)
  static const _channelName = 'High Importance Notifications';
  static const _channelDesc = 'Important notifications with custom sound';

  // Android custom sound file must be at: android/app/src/main/res/raw/notification.wav
  static const _androidRawSoundName = 'notification'; // name only (no extension)
  // iOS custom sound must be in Runner bundle and ≤ 30s: ios/Runner/notification.wav
  static const _iosSoundFile = 'notification.wav';

  // ==== STATE ====
  final fcmToken = ''.obs;
  late final FirebaseMessaging _messaging;
  final presistentData = PresistentData();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  late final AndroidNotificationChannel channel;

  String getFcmToken() => fcmToken.value;
  void setFcmToken(String t) => fcmToken.value = t;

  @override
  void onInit() {
    super.onInit();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _initLocalNotifications(); // plugin init + channel with sound + permissions
    await _initFirebaseMessaging();  // permissions + listeners + initial message
    // Optional: fetch server-side notifications cache on boot
    getNotification();
  }

  // ------------------ Local notifications (Android/iOS) ------------------
  Future<void> _initLocalNotifications() async {
    // Init settings
    const androidInit = AndroidInitializationSettings('@drawable/ic_stat_logo_transparent');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);
    await flutterLocalNotificationsPlugin.initialize(initSettings);

    // Android 13+ runtime permission
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    // Create channel WITH sound (new id to avoid cached settings)
    channel = const AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDesc,
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound(_androidRawSoundName),
      enableVibration: true,
      showBadge: true,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  // ------------------ Firebase Messaging ------------------
  Future<void> _initFirebaseMessaging() async {
    _messaging = FirebaseMessaging.instance;

    // iOS foreground presentation behavior
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Request FCM permissions (iOS + Android 13+)
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    debugPrint('FCM permission: ${settings.authorizationStatus}');

    // (Optional) Get/save token
    // final token = await _messaging.getToken();
    // if (token != null) { setFcmToken(token); presistentData.writeFcmToken(token); }

    // Foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // App opened from background by tapping a notification
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpen);

    // App opened from terminated by tapping a notification
    final initial = await FirebaseMessaging.instance.getInitialMessage();
    if (initial != null) {
      await _handleMessageOpen(initial);
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    // Mark app badge/state
    final auth = presistentData.getAuthToken();
    if (auth != null && auth.isNotEmpty) {
      final homeController = Get.isRegistered<HomeController>()
          ? Get.find<HomeController>()
          : Get.put(HomeController(authProvider: AuthProvider()));
      homeController.setIsThereNotification(true);
    }

    final title = message.notification?.title ?? message.data['title'];
    final body  = message.notification?.body  ?? message.data['body'];

    // Show a light in-app banner (optional)
    if (title != null || body != null) {
      showSimpleNotification(
        InkWell(
          overlayColor: const MaterialStatePropertyAll(Colors.transparent),
          onTap: () => _routeByServerActionIfAny(message),
          child: Text(
            title ?? '',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: ThemeController.to.getIsDarkMode
                  ? containerColorLightTheme
                  : Colors.black,
            ),
          ),
        ),
        subtitle: Text(
          body ?? '',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: ThemeController.to.getIsDarkMode
                ? unselectedBottomBarItemColorDarkTheme
                : Colors.black,
          ),
        ),
        background: ThemeController.to.getIsDarkMode
            ? containerColorDarkTheme
            : containerColorLightTheme,
        duration: Duration(seconds: defaultSnackbarDuration),
        autoDismiss: true,
        slideDismissDirection: DismissDirection.up,
      );
    }

    // Always show a local notification (ensures heads-up + custom sound)
    if (title != null || body != null) {
      final androidDetails = AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        sound: const RawResourceAndroidNotificationSound(_androidRawSoundName),
        icon: '@drawable/ic_stat_logo_transparent',
        color: mainColor,
      );
      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        sound: _iosSoundFile, // include extension on iOS
      );

      flutterLocalNotificationsPlugin.show(
        message.hashCode,
        title,
        body,
        NotificationDetails(android: androidDetails, iOS: iosDetails),
        payload: jsonEncode(message.data),
      );
    }
  }

  Future<void> _handleMessageOpen(RemoteMessage message) async {
    await _routeByServerActionIfAny(message);
  }

  Future<void> _routeByServerActionIfAny(RemoteMessage message) async {
    try {
      // Prefer explicit server action in data payload if present
      final dataAction = (message.data['action'] ?? '').toString();
      if (dataAction.isNotEmpty) {
        changePageUsingActions(dataAction);
        return;
      }

      // Otherwise try to match by title/body with your server list
      final notifs = await getNotification();
      final title = message.notification?.title ?? message.data['title'];
      final body  = message.notification?.body  ?? message.data['body'];
      final match = notifs.where((n) => n.title == title && n.description == body).toList();

      if (match.isNotEmpty && match.last.action != null) {
        changePageUsingActions(match.last.action!);
      } else {
        Get.toNamed('/notification');
      }
    } catch (_) {
      Get.toNamed('/notification');
    }
  }

  // ------------------ Server notifications fetch (unchanged logic) ------------------
  Future<List<NN.Notification>> getNotification() async {
    final authToken = presistentData.getAuthToken();
    final headers = {'Authorization': "Bearer $authToken"};

    try {
      final uri = Uri.https("app.fundbucks.com", "/api/v1/notifications");
      final response = await http.get(uri, headers: headers);
      final jsonResponse = json.decode(response.body);
      final List<dynamic> jsonList = jsonResponse['data'];
      return jsonList
          .map((j) => NN.Notification.fromJson(j as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('getNotification error: $e');
      return [];
    }
  }

  // ------------------ Navigation by action (your original switch, kept) ------------------
  void changePageUsingActions(String action) {
    if (presistentData.getAuthToken()?.isNotEmpty != true) return;

    final homeController = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController(authProvider: AuthProvider()));

    switch (action) {
      case 'p0':
        homeController.setIndex(0);
        break;
      case 'p0-e':
        homeController.setIndex(0);
        Get.find<AccountController>().scrollToItem();
        break;
      case 'p1':
        homeController.setIndex(1);
        break;
      case 'p1-e':
        homeController.setIndex(1);
        Get.find<ReportController>().scrollToItem();
        break;
      case 'p2-0':
        homeController.setIndex(2);
        Get.find<OperationController>().setIndex(1);
        break;
      case 'p2-0-e':
        homeController.setIndex(2);
        final op = Get.find<OperationController>();
        op.setIndex(1);
        op.scrollToItem();
        break;
      case 'p2-1':
        homeController.setIndex(2);
        Get.find<OperationController>().setIndex(0);
        break;
      case 'p2-1-e':
        homeController.setIndex(2);
        final op = Get.find<OperationController>();
        op.setIndex(0);
        op.scrollToItem();
        break;
      case 'p3-0':
        homeController.setIndex(3);
        Get.find<ContactController>().selectIndex(0);
        break;
      case 'p3-1':
        homeController.setIndex(3);
        Get.find<ContactController>().selectIndex(1);
        break;
      case 'p3-2':
        homeController.setIndex(3);
        Get.find<ContactController>().selectIndex(2);
        break;
      case 'p4':
        homeController.setIndex(4);
        break;
      case 'p5':
        homeController.setIndex(4);
        Get.toNamed(Routes.SUPPORT_CARD);
        break;
      default:
        Get.toNamed('/notification');
        break;
    }
    homeController.update();
  }

  // ------------------ Optional: manual sound test ------------------
  Future<void> testCustomSound() async {
    final android = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: const RawResourceAndroidNotificationSound(_androidRawSoundName),
      icon: '@drawable/ic_stat_logo_transparent',
      color: mainColor,
    );
    const ios = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
      sound: _iosSoundFile,
    );
    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'Sound test',
      'You should hear your custom tone',
      NotificationDetails(android: android, iOS: ios),
    );
  }
}
