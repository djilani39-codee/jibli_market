import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/src/easy_localization_controller.dart';
import 'package:easy_localization/src/localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../firebase_options.dart';

@pragma('vm:entry-point')
Future<void> onDidReceiveBackgroundNotificationResponse(
    NotificationResponse response) async {}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await initTranslation();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterLocalNotificationsPlugin().show(
    payload: jsonEncode(message.data),
    message.messageId.hashCode,
    message.notification?.title??"",
    message.notification?.body??"",
    const NotificationDetails(
      android: AndroidNotificationDetails(
        "jibli_notifications",
        "High Importance Notifications",
      ),
    ),
  );
}

initTranslation() async {
  await EasyLocalizationController.initEasyLocation();

  final controller = EasyLocalizationController(
    saveLocale: true,
    //mandatory to use EasyLocalizationController.savedLocale
    fallbackLocale: const Locale("ar"),
    supportedLocales: [const Locale("ar"), const Locale("fr")],
    assetLoader: const RootBundleAssetLoader(),
    useOnlyLangCode: false,
    useFallbackTranslations: true,
    path: 'assets/translations',
    onLoadError: (FlutterError e) {},
  );
  await controller.loadTranslations();

  Localization.load(controller.locale,
      translations: controller.translations,
      fallbackTranslations: controller.fallbackTranslations);
}

class NotificationSetUp {
  static Future<void> init() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    FirebaseMessaging.instance.subscribeToTopic("jibli_client");

    /// background
    FirebaseMessaging.onMessageOpenedApp.listen((event) async {


    });

    /// terminated
    messaging.getInitialMessage().then(
      (value) async {
        if (value == null) return;

      },
    );

    await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    await _setUpNotifications();
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );


    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // RemoteNotification? notification = message.notification;
      // AndroidNotification? android = message.notification?.android;
      // AppleNotification? apple = message.notification?.apple;

      FlutterLocalNotificationsPlugin().show(
        payload: jsonEncode(message.data),
        message.messageId.hashCode,
        message.notification?.title??"",
        message.notification?.body??"",
        NotificationDetails(
          android: AndroidNotificationDetails(
            styleInformation:
                BigTextStyleInformation(message.data["body"].toString().tr()),
            "jibli_notifications",
            "High Importance Notifications",
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            badgeNumber: 1,
            presentSound: true,
            presentBanner: true,
            presentList: true,
            presentBadge: true,
          ),
        ),
      );


    });
  }

  static _setUpNotifications() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'jibli_notifications', // id
      'jibli', // title
      importance: Importance.max,
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings("@mipmap/ic_launcher");
    DarwinInitializationSettings initializationSettingsDarwin =
        const DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
      // onDidReceiveLocalNotification:
      //     (int id, String? title, String? body, String? payload) {
      //   navigateToDestination(jsonDecode(payload ?? "{}"));
      // },
    );
    InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveBackgroundNotificationResponse:
          onDidReceiveBackgroundNotificationResponse,
    );
  }
}
